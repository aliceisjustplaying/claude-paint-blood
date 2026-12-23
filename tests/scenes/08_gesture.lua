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
local ink = pile{{"Prussian blue", 1}}
local ochre = pile{{"yellow ochre", 1}}
b = brush{kind="round", width=64, point=0.75, stiffness=0.54, bristles=32}
b:load(ink, 0.8)
b:load(ochre, 0.65, {side=-1, share=0.45, streak=0.2})
b:gesture({{140, 450, 0.3}, {360, 125, 0.93}, {610, 535, 0.8}, {890, 175, 0.1}},
          {wobble=1.8, orient="across", ramps={0.12, 0.22}})
b:touch(655, 180, {pressure=0.68, angle=0.33, twist=0.1, drag={5, 1}})
print("gesture")
