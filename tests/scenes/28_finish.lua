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
local b = brush("flat",100)
b:load(pile{{"red earth",2},{"vermilion",1}},0.95)
b:stroke({{115,410},{875,230}},{pressure=0.9})
local ok = pcall(varnish)
print("wet",ok)
wait(90 * 24 * 60)
varnish{coats=0.44,vary=0.08,seed=7}

--@ chunk 3
wait(90 * 24 * 60)
cracks{island_mm=11,width_um=125,dirt=0.6,seed=45}
relief(0.42,0.35)
print("finished")
