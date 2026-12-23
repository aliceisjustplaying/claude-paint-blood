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
r = pile{{"vermilion", 2}, {"red earth", 1}, blot=0.12}
k = knife{width=140}
k:load(r, 1)
k:lay({{150, 275},{520, 350},{880, 285}}, {pressure={0.6,0.82}, lift=0.1})
k:wipe()
k:scrape({{370, 150},{500, 550}}, {pressure=0.8, lift=0.4})
print("knife")
