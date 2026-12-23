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
local contour = outline{{180,520,"c"}, {320,135}, {625,185,"c"}, {775,490}, char="firm", seed=5}
local pigment = pile{{"raw umber", 1}, {"cobalt blue", 1}}
local b = brush("round", 33)
b:load(pigment, 1)
contour:paint(b, {pressure=0.76, dip={pigment, 0.75}, every=3})
print("contour", contour:mask():at(395,335) > 0.6)
