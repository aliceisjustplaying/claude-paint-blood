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
work(m,{pile=p,edge="soft",tool="flat 24"}) work(ellipse(500,400,150),{pile=q,edge={found=1,soft=1,lost=1,period=60,waver=2,reach=1.5,seed=3},tool="filbert 14"}) print(wait(0))
--@ chunk 3
work(m,{pile=r,edge=function(x,y) return x/1000 end,clip=true,ruler=true,order=0.5,load=0.3}) work(m,{pile=q,edge={quality="lost"},coverage=0.5,clip=rect(0,0,400,1000)}) work(m,{pile=p,edge=0.3,order="scatter",dips={2}}) print(wait(0))
--@ chunk 4
work(m,{pile=p,edge=m:blur(30),clip=ellipse(500,400,100),order="passages",curve=0.1}) print(wait(0))
