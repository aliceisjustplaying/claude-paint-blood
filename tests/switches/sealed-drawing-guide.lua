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
local pen = pencil("6B")
pen:line({{100,350},{910,350}}, {pressure=0.9})
print("guide",math.floor(drawing_guide():area()+0.5))
local b = brush("flat",110)
b:load(pile{{"lead white",1}},1)
b:stroke({{95,350},{915,350}}, {pressure=0.9})
erase(rect(0,0,W,H),{strength=1})
print("remaining",math.floor(drawing_guide():area()+0.5))
