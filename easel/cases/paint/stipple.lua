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
stipple(m,{pile=p}) print(wait(0),rand())
--@ chunk 3
stipple(m,{pile=q,width=12,coverage=function(x,y) return x/800 end,pressure={0.2,0.9},dips={10,0.7,0.3},drag={6,0.5},twist=1,cluster={0.6,50},feather=0.8,mix_jitter=0.2,seed=4}) print(wait(0))
--@ chunk 4
stipple(ellipse(500,400,200),{pile=r,tool="round 10",drag=5,cluster=0.4,clip=true}) stipple(ellipse(500,400,200),{pile=p,tool={"fan",20},clip=rect(0,0,500,1000),coverage=0.5}) print(wait(0))
