--@ engine 9
--@ box hopper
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
print("hopper",table.concat(tubes(),", "))
local gold = pile{{"pale cadmium", 3}, {"deep cadmium", 1}}
local cobalt = pile{{"cerulean blue", 2}, {"zinc white", 1}}
local b = brush("flat",86)
b:load(gold,1)
b:stroke({{170,225},{830,225}},{pressure=0.8})
b:wipe(1)
b:load(cobalt,1)
b:stroke({{170,455},{830,455}},{pressure=0.8})
