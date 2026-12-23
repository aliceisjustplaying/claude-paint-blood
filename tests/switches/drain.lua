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
--@ paper

--@ chunk 1
canvas{size=180, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 1}}, um=100, apply="knife", texture=0,absorbent=1}}}

--@ chunk 2
brown = pile{{"raw umber", 2},{"red earth", 1}, medium=0.45}
b = brush("flat", 120)
b:load(brown, 1)
b:stroke({{175, 335}, {840, 335}}, {pressure=1})
print("initial", drying(500, 335), drying(750, 80))

--@ chunk 3
print("wait", wait(31))
print("after", drying(500, 335), b:fullness() < 1)
wait(60 * 24 * 7)
print("week", drying(500, 335))
