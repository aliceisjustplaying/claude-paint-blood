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
canvas{size=180, aspect=1.5, linen=11, seed=14, ground={
  {pile={{"lead white",1}}, um=90, apply="knife", texture=0}
}}

--@ chunk 2
local orb = body.ellipsoid({500,320,0}, {236,201,158})
local f = form{{orb}, light={from={-1,-0.7}, front=0.5, ambient=0.2}}
local b = brush("flat",160)
b:load(pile{{"red earth",3},{"raw umber",1}},1)
b:stroke({{180,320},{840,320}}, {pressure=0.9, clip=f:lit{parts={1},soft=0.12}})
print("form", f:part(500,320))
