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
-- A tiny study of a headland and one sail.
canvas{size=165, aspect=1.5, linen=10, seed=22, ground={
  {pile={{"lead white",8},{"yellow ochre",1}}, um=100, apply="knife", texture=0.08}
}}

--@ chunk 2
sky = pile{{"lead white",5}, {"cobalt blue",1}, medium=0.18}
water = pile{{"Prussian blue",1}, {"lead white",2}, {"green earth",2}}
headland = pile{{"green earth",3},{"raw umber",2}, {"lead white",1}}
work(rect(0,0,W,356), {pile=sky, hand="broad", coverage=1.9, tool="flat 62", angle=0.04, clip=true, seed=85})
work(above(function(x) return 366 + 10*math.sin(x/130) end) *
     below({{0,149}, {265,215}, {590,320}, {760,365}, {1000,341}}),
     {pile=headland, hand="broad", coverage=2.5, tool="flat 44", clip=true, seed=18})
work(rect(0,355,W,H-355), {pile=water, hand="broad", coverage=1.8, tool="flat 57", clip=true, seed=91})

--@ chunk 3
wait(8*60)
red = pile{{"vermilion",3}, {"red earth",1}}
sail = poly({{600,390},{674,157},{676,396}})
work(sail, {pile=red, hand="body", tool="flat 42", angle=1.5, coverage=3, clip=true, seed=27})
b = brush("flat", 20)
b:load(pile{{"bone black",1},{"raw umber",3}}, 0.85)
b:stroke({{572,415}, {711,415}}, {pressure={0.7,0.92}, ramps={0.06,0.14}})
print("sail")
