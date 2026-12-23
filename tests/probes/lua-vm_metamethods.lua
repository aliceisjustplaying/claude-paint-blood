--@ engine 9
--@ knife-skim
--@ palette-carried-paint
--@ limbs-join-nearest
--@ reload-finite
--@ blend-feather
--@ brush-skim
--@ blend-at-masks
--@ glaze-film
--@ liquid-film-levels
--@ sealed-drawing-guide
--@ drawing-optics
--@ rag-lift
--@ full-palette-refuses
--@ pastel-current-heap
--@ calls-agree
--@ drain
--@ paper

--@ chunk 1
canvas{size=180, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 1}}, um=100, apply="knife", texture=0}}}

--@ chunk 2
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
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a + b end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a + a end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b + a end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b + b end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 + a end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a + 1 end)
probe(function() local a,b = {},{}; local mt = {__add=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' + a end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a - b end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a - a end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b - a end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b - b end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 - a end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a - 1 end)
probe(function() local a,b = {},{}; local mt = {__sub=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' - a end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a * b end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a * a end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b * a end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b * b end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 * a end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a * 1 end)
probe(function() local a,b = {},{}; local mt = {__mul=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' * a end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a / b end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a / a end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b / a end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b / b end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 / a end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a / 1 end)
probe(function() local a,b = {},{}; local mt = {__div=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' / a end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a // b end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a // a end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b // a end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b // b end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 // a end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a // 1 end)
probe(function() local a,b = {},{}; local mt = {__idiv=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' // a end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a % b end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a % a end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b % a end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b % b end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 % a end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a % 1 end)
probe(function() local a,b = {},{}; local mt = {__mod=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' % a end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ^ b end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ^ a end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ^ a end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ^ b end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 ^ a end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ^ 1 end)
probe(function() local a,b = {},{}; local mt = {__pow=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' ^ a end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a & b end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a & a end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b & a end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b & b end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 & a end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a & 1 end)
probe(function() local a,b = {},{}; local mt = {__band=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' & a end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a | b end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a | a end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b | a end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b | b end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 | a end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a | 1 end)
probe(function() local a,b = {},{}; local mt = {__bor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' | a end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~ b end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~ a end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ~ a end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ~ b end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 ~ a end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~ 1 end)
probe(function() local a,b = {},{}; local mt = {__bxor=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' ~ a end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a << b end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a << a end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b << a end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b << b end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 << a end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a << 1 end)
probe(function() local a,b = {},{}; local mt = {__shl=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' << a end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >> b end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >> a end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b >> a end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b >> b end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 >> a end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >> 1 end)
probe(function() local a,b = {},{}; local mt = {__shr=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' >> a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a == b end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a == a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b == a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b == b end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 == a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a == 1 end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' == a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~= b end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~= a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ~= a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b ~= b end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 ~= a end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a ~= 1 end)
probe(function() local a,b = {},{}; local mt = {__eq=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' ~= a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a < b end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a < a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b < a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b < b end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 < a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a < 1 end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' < a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a <= b end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a <= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b <= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b <= b end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 <= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a <= 1 end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' <= a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a > b end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a > a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b > a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b > b end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 > a end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a > 1 end)
probe(function() local a,b = {},{}; local mt = {__lt=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' > a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >= b end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b >= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b >= b end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 >= a end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a >= 1 end)
probe(function() local a,b = {},{}; local mt = {__le=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' >= a end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a .. b end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a .. a end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b .. a end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return b .. b end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return 1 .. a end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return a .. 1 end)
probe(function() local a,b = {},{}; local mt = {__concat=function(x,y) return rawequal(x,a) end}; setmetatable(a,mt); return '7' .. a end)
probe(function() local a=setmetatable({},{__unm=function(x,y) return x==y end}); return -a end)
probe(function() local a=setmetatable({},{__len=function(x,y) return x==y end}); return #a end)
probe(function() local a=setmetatable({},{__bnot=function(x,y) return x==y end}); return ~a end)
print(count, errors, digest)
