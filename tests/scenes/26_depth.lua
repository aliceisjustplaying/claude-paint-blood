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
local base = world{eye=1.65, horizon=265, fov=55, sun={azimuth=32, elevation=38}}
local p = base:spot_at(0,8)
local orb = body.ellipsoid(p:p(0,1.25,0), p:size(1,1.25,1))
local stage, id = base:place(p,orb)
local haze = mask(function(x,y) return x >= 485 and 0.6 or 0 end)
stage = stage:layer("veil", haze, 4)
v = stage:view()
print("bodies",base.bodies,stage.bodies,id,v:part(id),#v:layers())
local stack = v:seen(520,310)
print("overlap", #stack, stack[1].layer, stack[2].body)
local cover = v:visible(id)
print("visible",cover:at(430,310),cover:at(520,310))
local b = brush("flat",135)
b:load(pile{{"cobalt blue",1}, {"green earth",2}}, 0.92)
b:stroke({{180,305},{810,305}}, {pressure=0.87, clip=cover})

--@ chunk 3
print("depth",v:what(420,340),math.floor(100*v:at(420,340).dist+0.5))
local behind = v:behind("veil")
print("occlusion",behind:at(520,310),behind:at(430,310))
