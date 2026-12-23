--@ engine 9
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
local b = brush("flat",110)
b:load(pile{{"Prussian blue",1}},1)
b:stroke({{160,320},{850,320}},{pressure=0.96})
local k = knife{width=155}
k:load(pile{{"vermilion",1}},1)
k:lay({{220,320},{835,320}},{pressure=0.25})
