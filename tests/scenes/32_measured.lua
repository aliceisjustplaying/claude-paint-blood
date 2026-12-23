--@ box every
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

--@ chunk 1
canvas{size=180, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 3}, {"Mars red", 1}}, um=60, apply="brush"},
               {pile={{"lead white", 6}, {"Indian yellow", 1}}, um=40, apply="knife", texture=0.3}}}

--@ chunk 2
-- The tubes that engine 10 mixes by new measurements or by a rule: alone, in white and in blue.
names = {"cadmium yellow", "pale cadmium", "deep cadmium", "Mars red", "barium yellow", "strontium yellow", "zinc yellow",
         "Indian yellow", "Antwerp blue", "orange chrome", "magenta", "bitumen"}
for i, name in ipairs(names) do
    local x = (i - 0.5) * 1000 / #names
    local own, tint, blue = pile{{name, 1}}, pile{{name, 1}, {"lead white", 4}}, pile{{name, 1}, {"cobalt blue", 1}, medium=0.2}
    print(name, own, tint, blue)
    for row, paint in ipairs{own, tint, blue} do
        local b = brush("flat", 64)
        b:load(paint, 0.9)
        b:stroke({{x, 90 * row - 65}, {x, 90 * row + 5}}, {pressure=0.8})
    end
    palette{scrape={own, tint, blue}}
end

--@ chunk 3
wait(60 * 24 * 20)
glaze = pile{{"Indian yellow", 2}, {"yellow lake", 1}, thinner=0.3, medium=0.5}
work(rect(60, 20, 400, 200), {pile=glaze, hand="glaze", seed=79, coverage=0.7})

--@ chunk 4
-- Wet films over wet ones, then a knife, a rag and a blender through them.
green = pile{{"zinc yellow", 3}, {"Antwerp blue", 1}}
work(rect(60, 330, 880, 270), {pile=green, hand="broad", tool="flat 46", seed=50, coverage=1.2})
for i, name in ipairs{"cadmium yellow", "Mars red", "barium yellow", "pale smalt"} do
    local b = brush("filbert", 50)
    b:load(pile{{name, 3}, {"lead white", 1}}, 1)
    b:stroke({{230 * i - 160, 400}, {230 * i - 20, 530}}, {pressure=0.35})
end
k = knife{width=50}
k:load(pile{{"strontium yellow", 1}}, 0.8)
k:lay({{120, 635}, {620, 635}}, {pressure={0.4, 0.6}, lift=0.2})
k:wipe()
k:scrape({{420, 350}, {440, 560}}, {pressure=0.6, lift=0.2})
cloth = rag{width=60}
cloth:dip(0.4)
cloth:wipe({{640, 380}, {760, 600}}, {pressure={0.4, 0.7}})
blend(rect(560, 420, 90, 150), {seed=86, angle=0.2, coverage=0.3})
