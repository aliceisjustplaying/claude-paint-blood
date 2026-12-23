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
canvas{size=400, aspect=1.25, linen=15, seed=7, ground={{pile={{"lead white",1}}, um=120, apply="knife"}}}
function e(...) local ok,m=pcall(...) if not ok then print(tostring(m):match("[^\n]*")) else print("ok",m) end end
p=pile{{"lead white",1},{"yellow ochre",0.3}} q=pile{{"cobalt blue",1},medium=0.2} r=pile{{"vermilion",2},{"lead white",1},thinner=0.4} b=brush("filbert",20)
m=rect(200,200,600,400)
--@ chunk 2
work(m,{pile=q,hand="body"}) blend(m) print(wait(0)) blend(m,{coverage=1,angle=1.57,tool="badger 60"}) work(m,{hand="blend",clip=false}) print(wait(0))
--@ chunk 3
wait(20000) work(m,{hand="glaze",pile=q}) print(wait(0))
--@ chunk 4
work(m,{hand="scumble",pile=p,coverage=1}) work(m,{hand="body",blender=true,tool="flat 40",coverage=1}) print(wait(0))
