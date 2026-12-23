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
local h=canvas{size=500,aspect=1,linen=18,raw="cotton duck",seed=11}
print(h,W,H,math.type(h))
b=brush("filbert",60) b:load(pile{{"cobalt blue",1},{"lead white",1},medium=0.2,thinner=0.3},1) b:stroke({{100,200},{900,600}}) wait(90) print(b,soaked(500,400),drying(500,400))
