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
--@ rag-lift
--@ full-palette-refuses
--@ pastel-current-heap
--@ calls-agree
--@ drain
--@ paper

--@ chunk 1
canvas{size=90, aspect=1.5, paper={}, seed=23}

--@ chunk 2
stick = pastel(pile{{"vermilion", 1}, {"lead white", 2}}, {kind="soft"})
local p = pencil("6B")
p:rule({95,170}, {825,175}, {pressure=0.9})
lay_sheet(rect(615, 40, 110, 580))
stick:stroke({{85,171}, {820,180}}, {force=2.3, alt=61})
stick:side({{145,315}, {865,480}}, {force=1.7})
lift_sheet()
smudge({{340,175}, {425,465}}, {force=1})
local s = pastel(pile{{"Prussian blue", 1}}, {kind="soft"})
s:stroke({{85,163}, {820,183}}, {force=2.3, alt=61})
fix()
erase(rect(15,105,585,310),{strength=0.82})
print(feel(335, 175))
