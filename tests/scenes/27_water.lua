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
local lake = world{
    eye=1.7, horizon=255, fov=52, sun={azimuth=30,elevation=35},
    water={level=0.1, ripple={0.12,0.9,0.4,91}}
}
local p = lake:spot_at(0,11)
local marker = body.ellipsoid(p:p(0,1,0),p:size(1.6,1,1.25))
local scene = lake:place(p,marker)
local v = scene:view()
local calls = 0
local m = v:mask(function(point)
    calls = calls + 1
    return point.what == "water" and 1 or 0
end)
local function area(q) return math.floor(q:area()+0.5) end
print("water",calls,v:what(420,545),area(m),area(v:water()))
print("reflections",area(v:reflections()),area(v:cast_shadow()))
local b = brush("flat",130)
b:load(pile{{"Prussian blue",1}, {"lead white",2}},0.8)
b:stroke({{250,510},{755,510}},{pressure=0.94,clip=v:reflections()})
