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
--@ chunk 2
b:load(q,1) print(b:spatter{at={300,300},toward={200,50}}) print(b) b:load(r,1) print(b:spatter{at={500,500},toward={0,-300},spread=1.2,force=1,clip=rect(400,100,300,300)}) print(b:spatter{at=600,toward=100,force=0}) print(rand())
e(b.spatter,b) e(b.spatter,b,{}) e(b.spatter,b,{at={1,2}}) e(b.spatter,b,{at={1,2},toward={0/0,1}}) e(b.spatter,b,{at={1.5,2},toward={1/0,1}}) e(b.spatter,b,{at={1,2},toward={3,1},spread=2}) e(b.spatter,b,{at={1,2},toward={3,1},force=-1}) e(b.spatter,b,{at={1,2},toward={3,1},foo=1}) e(b.spatter,b,{at="x"}) e(b.spatter,b,{at={1,2},toward={3,1},clip=1})
d=brush("hog",40) e(b.dust,b,{{1,2},{3,4}}) print(d:dust({{100,100},{800,600}})) print(d:dust({{100,100},{800,600}},{pressure=1,tip=20})) e(d.dust,d) e(d.dust,d,{{1,2}}) e(d.dust,d,{{1,2},{3,4}},{tip=1}) e(d.dust,d,{{1,2},{3,4}},{foo=1}) e(d.dust,d,{{1,2},{3,4}},{pressure=0/0}) e(d.dust,d,{{1,2},{1e9,4}})
