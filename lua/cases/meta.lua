local V = {} V.__index = V
local function v(x, y) return setmetatable({x = x, y = y}, V) end
for _, op in ipairs{"add", "sub", "mul", "div", "mod", "pow", "idiv", "band", "bor", "bxor", "shl", "shr", "concat"} do V["__" .. op] = function(a, b) local function s(q) return type(q) == "table" and "v" .. q.x or tostring(q) end return op .. "(" .. s(a) .. "," .. s(b) .. ")" end end
V.__unm = function(a, b) return "unm" .. a.x .. tostring(rawequal(a, b)) end V.__bnot = function(a) return "bnot" .. a.x end V.__len = function(a) return "len" .. a.x end
V.__eq = function(a, b) return a.x == b.x end V.__lt = function(a, b) return (type(a) == "table" and a.x or a) < (type(b) == "table" and b.x or b) end V.__le = function(a, b) return (type(a) == "table" and a.x or a) <= (type(b) == "table" and b.x or b) end
V.__call = function(self, ...) return "call", self.x, ... end V.__tostring = function(a) return "V(" .. a.x .. ")" end
local a, b = v(1, 2), v(3, 4)
print(a + b, a + 1, 1 + a, a - b, a * 2, 2 / a, a % 3, 3 ^ a, a // 1, a & 1, 1 | a, a ~ b, a << 1, 1 >> a, a .. b, a .. "s", "s" .. a, 1 .. a, a .. "x" .. "y")
print(-a, ~a, #a, a == b, a == v(1, 5), a ~= b, a < b, a <= b, a > b, a >= b, a < 5, 5 < a, a <= 1, 1 >= a, a == 1)
print(a(1, 2), (a())) print(tostring(a), string.format("%s|%10s|%-10s|", a, a, a)) print(pcall(a, 7))
local log = {} local p = setmetatable({}, {__index = function(t, k) log[#log + 1] = "get " .. tostring(k) return k end, __newindex = function(t, k, x) log[#log + 1] = "set " .. tostring(k) rawset(t, k, x) end})
p.a = 1 p.a = 2 p[1] = p.b print(p.a, p[1], p[2], table.concat(log, ";"))
local base = setmetatable({}, {__index = {deep = "d"}, __newindex = base}) local d = setmetatable({}, {__index = base}) print(d.deep, d.none)
local prox = {} local w = setmetatable({}, {__newindex = prox}) w.k = 5 print(rawget(w, "k"), prox.k)
print(#setmetatable({1, 2}, {__index = function(t, k) return k end}), setmetatable({}, {__index = function(t, k) return k end})[7])
print(pcall(function() return setmetatable({}, {__name = "My"}) + 1 end)) print(pcall(function() return setmetatable({}, {__name = "My"}) < 1 end)) print(tostring(setmetatable({}, {__name = "My"})), string.format("%s", setmetatable({}, {__name = "My"})))
print(pcall(tostring, setmetatable({}, {__tostring = function() return 5 end}))) print(pcall(tostring, setmetatable({}, {__tostring = function() return {} end}))) print(pcall(tostring, setmetatable({}, {__tostring = function() error("ts") end})))
print(pcall(string.format, "%s", setmetatable({}, {__tostring = function() return {} end}))) print(pcall(function() return ("%s"):format(setmetatable({}, {__tostring = function() error("ts") end})) end))
for k, x in pairs(setmetatable({}, {__pairs = function(t) return function(_, k) if not k then return 1, 2 end end, t, nil end})) do print("pairs", k, x) end
print(getmetatable(a) == V, getmetatable(hostmask(1)), getmetatable(print))
-- numbers with string metamethods
print("10" + 1, "3" * "4", 10 .. "", "0x10" + 0, " 5 " + 0, "1e2" // 1, -"3", "7" % 4) print(pcall(function() return "a" + 1 end)) print(pcall(function() return "1" + {} end)) print(pcall(function() return {} + "1" end)) print("1" + v(9, 9), v(9, 9) + "1", pcall(function() return "x" < 1 end))
-- close
do local function c(n) return setmetatable({}, {__close = function(_, e) print("close", n, e) end}) end
  do local x <close> = c("a") local y <close> = c("b") print("body") end
  print(pcall(function() local x <close> = c("x") error("boom", 0) end))
  print((function() local x <close> = c("r") return "ret", 1 end)())
  for i = 1, 2 do local z <close> = c(i) if i == 2 then break end end
  print(pcall(function() local x <close> = setmetatable({}, {__close = function(_, e) error("second:" .. tostring(e), 0) end}) error("first", 0) end))
  print(pcall(function() local x <close> = 5 end)) print(pcall(function() local x <close> = nil local y <close> = false return "fine" end))
  local function it() local i = 0 return function() i = i + 1 if i < 3 then return i end end, nil, nil, c("iter") end for i in it() do print("i", i) end for i in it() do break end
  local function gen() local x <close> = c("tail") return (function() return "t" end)() end print(gen())
  print(pcall(function() for i in it() do error("in loop", 0) end end))
end
-- upvalues shared and closed
local fns = {} do local s = 0 for i = 1, 3 do local loc = i * 10 fns[i] = {function() s = s + loc loc = loc + 1 return s, loc end, function() return loc, s end} end end for i = 1, 3 do print(fns[i][1]()) print(fns[i][1]()) print(fns[i][2]()) end
do local t = {} local i = 1 while i <= 3 do local j = i t[i] = function() j = j + 1 return j end i = i + 1 end print(t[1](), t[1](), t[2](), t[3]()) end
do local r = {} local n = 0 repeat local x = n r[#r + 1] = function() return x end n = n + 1 until x >= 2 print(r[1](), r[2](), r[3]()) end
do local t = {} local k = 0 ::again:: local z = k t[#t + 1] = function() z = z + 1 return z end k = k + 1 if k < 3 then goto again end print(t[1](), t[1](), t[2](), t[3]()) end
local function tail(n) if n == 0 then return "done" end return tail(n - 1) end print(tail(100000)) local function vt(n, ...) if n == 0 then return ... end return vt(n - 1, n, ...) end print(vt(5)) print(select("#", vt(100)))
print(hostcall(function(...) return select("#", ...), ... end, 1, nil, 3)) print(pcall(hostcall, function() error({}) end)) print(select(2, pcall(hostcall, function() error("s", 0) end)))
print(pcall(hostnum, "x")) print(hostnum("5"), hostnum(3)) print(select(2, pcall(function() hostcall(function() hostcall(function() local z = {} ; z.a.b = 1 end) end) end))) print(select(2, pcall(function() hostcall(function() hostcall(hostfail, "deep") end) end)))
local m = hostmask(2) local tt = {[m] = 1} print(tt[m], m == hostmask(2), m == m, #tostring(m), rawequal(m, m)) print(pcall(function() return m < m end)) print(pcall(function() return #m end)) print(pcall(function() return m .. "x" end)) print(pcall(function() return -m end)) print(m:grow(3), m:grow(1):area()) print(type(m.area), m.nothing)
print(string.format("%q", 1/3), string.format("%q", "a\nb\0c\"\\\r1\200"), string.format("%q", 0/0), string.format("%q", math.mininteger), string.format("%q", 1e999))
print(pcall(function() local t = setmetatable({}, {__index = function(t, k) error("idx " .. k) end}) return t.foo end)) print(pcall(next, {1, 2, 3}, 2)) print(next({1, 2, 3}, 2)) do local t = {a = 1, b = 2, 5, 6} local k, x = next(t) while k do io = (io or "") .. tostring(k) .. "=" .. tostring(x) .. " " t[k] = nil k, x = next(t, k) end print(io, next(t)) end
