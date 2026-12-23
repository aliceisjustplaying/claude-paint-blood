--@ engine 9
--@ knife-skim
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
palette{dirty=0.9}
local blue = pile{{"Prussian blue",1}, name="blue"}
local red = pile{{"vermilion",1}, name="red"}
local white = pile{{"lead white",1}, name="white"}
local a,b = brush("flat",110),brush("flat",110)
a:load(blue,1)
b:load(red,1)
a:load(white,1)
print(palette())
a:stroke({{160,320},{850,320}},{pressure=0.96})
