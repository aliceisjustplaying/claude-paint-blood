"""The Lua probes made by rule: every operator over a table of awkward values, loops, metamethods, closures and closing.

Each prints how many cases it ran, how many failed and a rolling checksum of what they gave.
"""

from itertools import product
from random import Random
from typing import Iterable

_HEADER = """\
local count, errors, digest = 0, 0, 17
local function add(s)
    for i = 1, #s do
        digest = (digest * 257 + string.byte(s, i)) % 2147483647
    end
    digest = (digest * 257 + 256) % 2147483647
end
local function record(ok, ...)
    count = count + 1
    if not ok then
        errors = errors + 1
        add("error")
        return
    end
    local n = select("#", ...)
    add(tostring(n))
    for i = 1, n do
        local v = select(i, ...)
        local kind = type(v)
        add(kind)
        if kind == "number" then add(math.type(v)) end
        if kind ~= "table" and kind ~= "function" then
            add(v ~= v and "nan" or tostring(v))
        end
    end
end
local function probe(f) record(pcall(f)) end
"""


def _batch(cases: Iterable[str]) -> str:
    return _HEADER + "".join(
        f"probe(function() {case} end)\n" for case in cases
    ) + "print(count, errors, digest)\n"


# Force instruction evaluation through locals, including signed overflow and
# mixed integer/float comparison near the limits of exact representation.
_LEFT = (
    "-9223372036854775808", "(-9223372036854775807-1)", "-9007199254740993",
    "-7", "-0.0", "-2.7", "0", "0.00001", "1", "3.14159", "9007199254740992",
    "9223372036854775807", "9223372036854775808.0", "(1/0)", "(-1/0)", "(0/0)",
    "'9'", "'13.5'", "true", "nil", "{}",
)
_RIGHT = (
    "-7", "-0.0", "0", "0.1", "1", "1.0", "2", "2.5", "999999999999999",
    "9223372036854775807", "(1/0)", "(-1/0)", "(0/0)", "'3'", "false",
)
_BINARY = {
    "add": "+", "sub": "-", "mul": "*", "div": "/", "idiv": "//", "mod": "%",
    "pow": "^", "band": "&", "bor": "|", "bxor": "~", "shl": "<<", "shr": ">>",
    "eq": "==", "ne": "~=", "lt": "<", "le": "<=", "gt": ">", "ge": ">=",
    "and": "and", "or": "or", "concat": "..",
}


def _loops(initials: tuple[str, ...]) -> Iterable[str]:
    limits = (
        "-3", "0", "0.34", "1", "1.0", "3", "9223372036854775807", "(1/0)",
        "(-1/0)", "(0/0)", "'3'", "false",
    )
    steps = ("1", "2", "-1", "-1.0", "0", "1.25", "(0/0)", "'3'")
    for initial, limit, step in product(initials, limits, steps):
        yield (
            f"local n,x=0,nil; for i={initial},{limit},{step} do "
            "n=n+1; x=i; if n==10 then break end end; return n,x"
        )


def _floats() -> Iterable[str]:
    rng = Random(1)
    for _ in range(300):
        x, y = rng.uniform(-200, 200), rng.uniform(-200, 200)
        op = rng.choice(["/", "*", "%", "+", "-", "^"])
        yield f"local x,y={x},{y}; return x {op} y"


def _metamethods() -> Iterable[str]:
    events = {"ne": "eq", "gt": "lt", "ge": "le"}
    for name, op in _BINARY.items():
        if name in ("and", "or"):
            continue
        event = events.get(name, name)
        for x, y in (("a", "b"), ("a", "a"), ("b", "a"), ("b", "b"),
                     ("1", "a"), ("a", "1"), ("'7'", "a")):
            yield (
                "local a,b = {},{}; "
                f"local mt = {{__{event}=function(x,y) return rawequal(x,a) end}}; "
                f"setmetatable(a,mt); return {x} {op} {y}"
            )
    for event, op in (("unm", "-"), ("len", "#"), ("bnot", "~")):
        yield (
            f"local a=setmetatable({{}},{{__{event}=function(x,y) return x==y end}}); "
            f"return {op}a"
        )


def probes() -> dict[str, str]:
    groups = {
        "vm_" + name: _batch(
            f"local a,b={x},{y}; return a {op} b" for x, y in product(_LEFT, _RIGHT)
        )
        for name, op in _BINARY.items()
    }
    groups["vm_floats"] = _batch(_floats())
    groups["vm_for_integer"] = _batch(_loops(("0", "1", "5")))
    groups["vm_for_float"] = _batch(_loops(("-17.23", "2.0", "'0'", "'2.5'")))
    groups["vm_for_nonfinite"] = _batch(_loops(("(-1/0)", "(1/0)", "(0/0)")))
    groups["vm_unary"] = _batch(
        f"return {op} ({v})" for op, v in product(("-", "#", "not", "~"), _LEFT)
    )
    groups["vm_metamethods"] = _batch(_metamethods())
    groups["vm_closures"] = _batch([
        "local i=2 local t={1,2,3} t[i],i,t[1]=6,2,5 return t[1],t[2],t[3],i",
        "local function f() return 4,5 end return 0,f(),(f()),f()",
        "local function f() return 4,5 end local function g(...) return 3,... end return g(f(),f())",
        "local x={} x[1]=1 x[3]=3 x[4]=4 return #x",
        "local z={nil,1,nil,2,nil} return #z",
        "local t={} local v=1 for i=1,5 do local d=i*2 "
        "t[i]=function(z) d=d+1 v=v+1 return d+v+z end end return t[1](4),t[5](0),t[1](4)",
        "local i=0 repeat i=i+1 local k=i*2 until k>=10 return i",
        "local v={} for k=1,10 do if k%2==0 then goto done end local x=k*3; "
        "v[k]=function() return k,x end; ::done:: end return v[1](),v[9]()",
        "local function f(a,...) return a,... end local t={1,2,3,f(4,5,6)} return #t,t[4],t[5],t[6]",
        "local f=function() end; local a,b,c=1,f(); return a,b,c,f()",
        "local function f(...x) x[1]=7; return x.n,x[2],... end; return f(1,2,nil,3)",
        "local function f(...x) x.n=5; return ... end; return f(1,2,3)",
        "local function f(...x) x.n=nil; return ... end; return f(1,2,3)",
    ])
    groups["vm_close"] = _batch([
        "local s=''; do local a <close> = setmetatable({}, "
        "{__close=function() s=s..'ok' end}); goto done end; ::done:: return s",
        "local s=''; local function clos(name) return setmetatable({}, "
        "{__close=function(t,e) s=s..name..(e or '') end}) end; "
        "local function f() local a <close> = clos('one'); local b <close> = clos('two'); "
        "error('x',0) end; local ok=pcall(f); return ok,s",
        "local n=0; local function step(t,i) i=i+1; if i<=3 then return i end end; "
        "local state=setmetatable({},{__close=function() n=n+100 end}); "
        "for i in step,nil,0,state do n=n+i end; return n",
        "local s=''; local state=setmetatable({},{__close=function() s='closed' end}); "
        "for i in function() return 1 end,nil,nil,state do break end; return s",
    ])
    return groups
