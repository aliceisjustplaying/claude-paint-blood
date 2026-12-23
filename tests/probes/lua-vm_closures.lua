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
probe(function() local i=2 local t={1,2,3} t[i],i,t[1]=6,2,5 return t[1],t[2],t[3],i end)
probe(function() local function f() return 4,5 end return 0,f(),(f()),f() end)
probe(function() local function f() return 4,5 end local function g(...) return 3,... end return g(f(),f()) end)
probe(function() local x={} x[1]=1 x[3]=3 x[4]=4 return #x end)
probe(function() local z={nil,1,nil,2,nil} return #z end)
probe(function() local t={} local v=1 for i=1,5 do local d=i*2 t[i]=function(z) d=d+1 v=v+1 return d+v+z end end return t[1](4),t[5](0),t[1](4) end)
probe(function() local i=0 repeat i=i+1 local k=i*2 until k>=10 return i end)
probe(function() local v={} for k=1,10 do if k%2==0 then goto done end local x=k*3; v[k]=function() return k,x end; ::done:: end return v[1](),v[9]() end)
probe(function() local function f(a,...) return a,... end local t={1,2,3,f(4,5,6)} return #t,t[4],t[5],t[6] end)
probe(function() local f=function() end; local a,b,c=1,f(); return a,b,c,f() end)
probe(function() local function f(...x) x[1]=7; return x.n,x[2],... end; return f(1,2,nil,3) end)
probe(function() local function f(...x) x.n=5; return ... end; return f(1,2,3) end)
probe(function() local function f(...x) x.n=nil; return ... end; return f(1,2,3) end)
print(count, errors, digest)
