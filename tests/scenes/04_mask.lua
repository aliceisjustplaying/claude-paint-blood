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
local center = 500
local m = mask(function(x,y)
    return (math.abs(x-center) < 290 and y > 160) and 1 or 0
end)
ring = (m * ellipse(center, 330, 400, 240) - rect(430, 0, 140, 660)):soften(15)
print("samples", ring:at(320, 300) > 0.8, ring:at(500, 300) < 0.1)
b = brush("filbert", 120)
b:load(pile{{"red earth", 1}}, 1)
b:stroke({{40, 330}, {950, 330}}, {clip=ring, pressure=1})
