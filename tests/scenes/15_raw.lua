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
canvas{size=230, aspect=1.5, linen=16, raw="linen", seed=33}

--@ chunk 2
print("bare", soaked(500, 350))
b = brush("flat", 130)
b:load(pile{{"cobalt blue", 1}, turps=0.24}, 0.95)
b:stroke({{135,350}, {865,350}}, {pressure=0.95})
print("painted", soaked(500, 350))
