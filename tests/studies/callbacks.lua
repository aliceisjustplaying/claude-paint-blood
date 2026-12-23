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
-- Functions called for every pixel: some only work a number out and may run anywhere, the rest must run in order.
canvas{size=180, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 1}}, um=100, apply="knife", texture=0}}}
local n, w = noise{seed=5, period=130, octaves=3, stretch={0,2.6}}, worley{seed=3, period=90}
local function sum(m)
    local s = 0
    for y=20,640,31 do for x=15,990,43 do s = s + m:at(x,y) end end
    return string.format("%.5f", s)
end
local function wave(x,y) return y + 34*n(x,y) + 0.04*(x-500) end
local bands = {{120,60},{300,45},{520,80}}
free = mask(function(x,y)
    local v = 0
    for _,b in ipairs(bands) do local d = (wave(x,y)-b[1])/b[2]; v = math.max(v, math.exp(-d*d)) end
    if x > 700 then v = v * smoothstep(1000,700,x) elseif x < 90 then return 0 end
    return clamp(v * lerp(0.6, 1, w:at(x,y)), 0, 1)
end)
local function most(...) return math.max(...) end
print("extra arguments", sum(mask(function(x,y) return most(0.2, n(x,y), w:at(x,y)) end)))
print("free", sum(free), sum(free:map(function(v) return v > 0.4 and 1 - v or v end)), sum(mask(function(x,y) return free:at(y,x) // 0.1 / 10 end)))

--@ chunk 2
local function sum(m)
    local s = 0
    for y=20,640,31 do for x=15,990,43 do s = s + m:at(x,y) end end
    return string.format("%.5f", s)
end
local count, first, last, seen = 0, nil, nil, {}
print("counts", sum(mask(function(x,y) count = count + 1; return count % 7 / 7 end)), count)
local tools = {hit = function() seen.n = (seen.n or 0) + 1; return seen.n % 5 / 5 end}
print("hidden in a table", sum(mask(function(x,y) return tools.hit() end)), seen.n)
print("escapes", sum(mask(function(x,y) if not first then first = function() return x end end; last = x; return 0 end)), first() ~= last)
print("a global", sum(mask(function(x,y) total = (total or 0) + x; return 0.5 end)), total)
local meta = setmetatable({}, {__index = function(t,k) count = count + 1; return count % 3 / 3 end, __add = function(a,b) count = count + 1; return 0.25 end})
print("in a metamethod", sum(mask(function(x,y) return meta.any end)), sum(mask(function(x,y) return meta + x end)), count)
print("caught", sum(mask(function(x,y) local ok = pcall(function() count = count + 1 end); return ok and 1 or 0 end)), count)
print("inserted", sum(mask(function(x,y) if x < 5 then table.insert(seen, y) end; return 0 end)), #seen)
local keys = {}
for i=1,480 do keys[i] = true end
local key, letter = pairs(keys), string.gmatch(string.rep("a", 480), ".")
local first480, both = mask(function(x,y) return key() and 1 or 0 end), nil
both = first480:map(function(v) return letter() and v or 0 end)
print("iterators from outside", string.format("%.1f %.1f", first480:area(), both:area()), key(), letter())
local ready = false
print("waits for the first call", sum(mask(function(x,y) if x + y < 25 then ready = true end; while not ready do end; return 0.5 end)))
print("fails at the first call", pcall(mask, function(x,y) if x + y < 25 then error("first", 0) end; while true do end end))
print("by chance", sum(mask(function(x,y) return rand() end)), string.format("%.6f", rand()))
print("at the end", pcall(mask, function(x,y) if x > 995 and y > 660 then count = -1; error("last") end; return 0 end), count)
print("no number", pcall(mask, function(x,y) if y > 600 then return "0.5" end; return 0 end), pcall(mask, function(x,y) if y > 600 then return {} end; return 0 end))
local m = mask(function(x,y) local p = {x,y}; return p[1] > p[2] and 1 or 0 end)
print("numbered", sum(m), tostring({}))

--@ chunk 3
o = pile{{"yellow ochre", 2}, {"raw umber", 1}}
b = pile{{"cobalt blue", 1}, {"lead white", 2}}
work(rect(60,60,880,540), {hand="body", tool="filbert 26", coverage=1.1, length={60,140}, seed=3,
    angle=function(x,y) local a = math.atan(y-330, x-500); return a > 2 and a - math.pi or a end,
    piles={{o, function(x,y) return smoothstep(200,700,x) end}, {b, function(x,y) return free:at(x,y) end}}})
