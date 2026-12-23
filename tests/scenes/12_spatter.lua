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
p = pile{{"Prussian blue", 3}, {"cobalt blue", 1}, medium=0.35}
b = brush("fan", 80)
b:load(p, 1)
local n = b:spatter{at={175, 320}, toward={415, 10}, spread=0.6, force=0.88}
print("spatter", n)
stipple(ellipse(685, 320, 175, 165), {pile=p, width=31, coverage=0.32, seed=77})
