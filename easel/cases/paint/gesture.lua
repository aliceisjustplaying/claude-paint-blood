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
b:load(p,1) b:gesture({{100,100,0.2},{400,150},{700,100,1},{900,300}}) print(b) b:load(q,0.8)
b:gesture({{100,300},{300,250},{500,420},{800,400}},{wobble=8,orient=0.4,ramps={0.1,0.2},shake=1.5}) b:load(r)
b:gesture({{100,600},{110,605,0.9},{600,500},{605,500,0.1},{900,600}},{wobble=2,orient="along",clip=rect(0,0,800,1000)}) print(b)
b:gesture({{200,700},{200,700},{400,720,0.7}}) b:gesture({{500,700,0.5},{500,700,0.5}}) print(b:fullness(),rand())
e(b.gesture,b) e(b.gesture,b,{}) e(b.gesture,b,{{1,2}}) e(b.gesture,b,{1,2}) e(b.gesture,b,{{1,2,2},{3,4}}) e(b.gesture,b,{{1,2,-0.1},{3,4}}) e(b.gesture,b,{{1,2,"x"},{3,4}}) e(b.gesture,b,{{1},{3,4}}) e(b.gesture,b,{{1,30000},{3,4}}) e(b.gesture,b,{{1.5,0/0},{3,4}})
e(b.gesture,b,{{1,2},{3,4}},{wobble=101}) e(b.gesture,b,{{1,2},{3,4}},{wobble="a"}) e(b.gesture,b,{{1,2},{3,4}},{foo=1}) e(b.gesture,b,{{1,2},{3,4}},{orient=true}) e(b.gesture,b,{{1,2},{3,4}},{clip="x"})
local t={} for i=1,2001 do t[i]={i,i} end e(b.gesture,b,t) t={} for i=1,20 do t[i]={(i%2)*39000-19500,0} end e(b.gesture,b,t)
