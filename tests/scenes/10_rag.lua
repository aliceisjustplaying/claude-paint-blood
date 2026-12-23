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
b = brush("flat", 145)
b:load(pile{{"bone black", 2},{"cobalt blue", 3}}, 0.98)
b:stroke({{80, 350}, {925, 315}}, {pressure=0.98})
cloth = rag{width=75}
cloth:dip(0.45)
cloth:wipe({{230,175}, {430,505}}, {pressure={0.55,0.88}})
cloth:blot(655, 350, {pressure=1.0})
print("rag", cloth.load > 0, cloth.damp > 0)
cloth:refold()
