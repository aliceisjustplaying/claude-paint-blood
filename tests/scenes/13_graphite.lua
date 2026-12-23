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
canvas{size=90, aspect=1.5, paper={grammage=145, tone={{"lead white", 8},{"yellow ochre", 1}}}, seed=23}

--@ chunk 2
p = pencil("4B")
p:line({{120,470},{440,105},{825, 515}}, {pressure={0.42,0.88,0.48}})
p:rule({60,462}, {870,122}, {pressure=0.86})
local c = chalk()
c:sketch({{100,310}, {650,330}, {915,360}}, {pressure=0.7})
erase({{250,100},{550,560}}, {width=32, strength=0.84})
fix()
print("drawing")
