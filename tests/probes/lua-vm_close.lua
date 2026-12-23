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
probe(function() local s=''; do local a <close> = setmetatable({}, {__close=function() s=s..'ok' end}); goto done end; ::done:: return s end)
probe(function() local s=''; local function clos(name) return setmetatable({}, {__close=function(t,e) s=s..name..(e or '') end}) end; local function f() local a <close> = clos('one'); local b <close> = clos('two'); error('x',0) end; local ok=pcall(f); return ok,s end)
probe(function() local n=0; local function step(t,i) i=i+1; if i<=3 then return i end end; local state=setmetatable({},{__close=function() n=n+100 end}); for i in step,nil,0,state do n=n+i end; return n end)
probe(function() local s=''; local state=setmetatable({},{__close=function() s='closed' end}); for i in function() return 1 end,nil,nil,state do break end; return s end)
print(count, errors, digest)
