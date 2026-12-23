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
p = pile{{"chrome yellow", 3}, {"vermilion", 1}}
local triangle = poly({{64, 612}, {330, 55}, {500, 540}})
local band = ribbon({{560,160},{680,535},{835,160}}, {55,92,62})
local seam = above({{20,230},{315,260},{870,205}})
local part = (triangle:grow(30) + band) * (-seam)
local d = part:distance():map(function(x) return clamp(x / 28, 0, 1) end)
local b = brush("flat", 160)
b:load(p, 1)
b:stroke({{20, 425},{980,425}}, {pressure=0.9, clip=d})
print("mask", d:at(334,415)>0.9, d:at(955,130)<0.1)
