--@ engine 9
--@ material 1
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
canvas{size=50, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 1}}, um=100, apply="knife", texture=0}}}

--@ chunk 2
-- Thin, oil-rich knife film on a 50 mm canvas.
local blade = knife{width=200}
local paint = pile{{"Prussian blue",1}, medium=0.45}
blade:load(paint,1)
blade:lay({{200,320},{760,320}}, {pressure=0.75})
wait(24*60)
print("day one", drying(350,320))

--@ chunk 3
wait(7*24*60)
print("day eight", drying(350,320))
