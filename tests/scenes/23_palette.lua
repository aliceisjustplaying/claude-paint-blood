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
palette{set_out={"lead white", "yellow ochre", "red earth"}, dirty=0.19}
light = pile{{"lead white",1}, name="light"}
red = pile{{"red earth",1}, name="brick"}
yellow = pile{{"yellow ochre",1}, name="ochre"}
b = brush("flat",90)
b:load(red, 0.91)
b:stroke({{150,145},{865,145}}, {pressure=0.89})
b:reload(yellow, 0.85)
b:stroke({{150,320},{865,320}}, {pressure=0.89})
palette{scrape={red},clean=true}
b:reload(light, 0.93)
b:stroke({{150,490},{865,490}}, {pressure=0.89})
print(palette())
