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
red = pile{{"vermilion", 4}, {"yellow ochre", 1}, medium=0.2, name="red"}
light = pile{{"lead white", 1}, name="light"}
rose = mix{{red, 1}, {light, 2}, name="rose"}
rose:add{{"red earth", 0.4}}
print(#tubes(), type(palette()))
print(rose)
for i, paint in ipairs({red, rose, light}) do
    local b = brush("filbert", 76)
    b:load(paint, 1)
    local x = 250 * i
    b:stroke({{x, 100}, {x, 530}}, {pressure={0.9, 0.6}})
end
