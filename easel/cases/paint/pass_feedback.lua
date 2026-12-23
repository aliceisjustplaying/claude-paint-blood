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
work(m,{pile=p}) wait(60*30) print(drying(500,400)) work(m,{pile=q,coverage=1}) print(drying(500,400)) blend(m) work(m,{pile=q,coverage=1,clip=rect(0,0,300,300)}) for i=1,3 do work(rect(300,300,100,100),{pile=p,coverage=1}) end
--@ chunk 3
work(rect(0,0,0,0),{pile=p}) work(rect(100,100,1,1),{pile=p}) stipple(rect(-50,-50,10,10),{pile=p}) work(m,{pile=p,clip=rect(200,200,10,10)}) blend(rect(0,0,0,0)) work(m,{pile=p,coverage=0}) stipple(rect(100,100,2,2),{pile=q,width=1})
