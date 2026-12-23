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
o = pile{{"yellow ochre", 2}, {"raw umber", 1}}
r = pile{{"vermilion", 1}, medium=0.32}
m = rect(200, 135, 600, 385)
work(m, {pile=o, hand="broad", tool="flat 46", seed=50, clip=true,
         length={80,140}, coverage=0.9, angle=function(x,y) return 0.5 * y / H end})
work(ellipse(460, 315, 230, 155), {pile=r, hand="glaze", seed=79, coverage=0.72})
blend(rect(370, 150, 100, 355), {seed=86, angle=0.2, coverage=0.24})
print("work")
