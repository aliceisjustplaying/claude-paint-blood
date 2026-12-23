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
e(work,m) e(work,m,3) e(work,nil,{}) e(work,3,{}) e(work,m,{}) e(work,m,{pile=3}) e(work,m,{foo=1}) e(work,m,{pile=p,hand="fist"}) e(work,m,{pile=p,hand={}}) e(work,m,{pile=p,tool="spoon 3"}) e(work,m,{pile=p,tool=3}) e(work,m,{pile=p,length="x"}) e(work,m,{pile=p,length={1}}) e(work,m,{pile=p,coverage="x"}) e(work,m,{pile=p,angle="x"}) e(work,m,{pile=p,angle={}}) e(work,m,{pile=p,angle=function() end}) e(work,m,{pile=p,load_at=function() return "a" end}) e(work,m,{pile=p,scale_at=true}) e(work,m,{pile=p,streak=2}) e(work,m,{pile=p,second=3}) e(work,m,{pile=p,second={}}) e(work,m,{pile=p,second={pile=q,foo=1}}) e(work,m,{pile=p,second={pile=q,side=3}}) e(work,m,{pile=p,second={pile=q,load=0/0}}) e(blend,m,{second={pile=q}})
e(work,m,{piles=3}) e(work,m,{piles={}}) e(work,m,{piles={3}}) e(work,m,{piles={{3,1}}}) e(work,m,{piles={{p,1/0}}}) e(work,m,{piles={{p,1},{q}}}) e(work,m,{piles={{p,1},{q,"x"}}}) e(work,m,{piles={{p,1},{q,function() return nil end}}}) e(work,m,{pile=p,cut_in=3}) e(work,m,{pile=p,pressure=true}) e(work,m,{pile=p,orient="x"}) e(work,m,{pile=p,dips=3}) e(work,m,{pile=p,dips={-1}}) e(work,m,{pile=p,dips={1,"x"}}) e(work,m,{pile=p,scrub=-1}) e(work,m,{pile=p,scrub="x"}) e(work,m,{pile=p,clip=3}) e(work,m,{pile=p,clip="x"}) e(work,m,{pile=p,ramps={}}) e(work,m,{pile=p,seed=-1}) e(work,m,{pile=p,seed="x"}) e(work,m,{pile=p,edge="x"}) e(work,m,{pile=p,edge={}}) e(work,m,{pile=p,edge={foo=1}}) e(work,m,{pile=p,edge={found=-1}}) e(work,m,{pile=p,edge=0.5,cut_in="round 3"}) e(work,m,{pile=p,edge=p}) e(work,m,{pile=p,edge={soft=1,waver="x"}}) e(work,m,{pile=p,curve="1"}) e(work,m,{pile=p,curve={}}) e(work,m,{pile=p,drift="x"}) e(work,m,{pile=p,order="up"}) e(work,m,{pile=p,order={}}) e(work,m,{pile=p,tool={"flat",3,hair=0}}) e(work,m,{pile=p,visible="sky"}) e(work,m,{pile=p,behind=1}) e(work,m,{pile=p,at=3,view=3}) e(work,m,{pile=p,hug=3,view=3,coverage=0.1}) e(blend,m,3) e(blend) e(blend,m,{foo=1})
e(stipple,m) e(stipple,m,{}) e(stipple,m,{foo=1}) e(stipple,m,{pile=p,width="x"}) e(stipple,m,{pile=p,width=0}) e(stipple,m,{pile=p,width=-4}) e(stipple,m,{pile=p,tool="x"}) e(stipple,m,{pile=p,coverage="x"}) e(stipple,m,{pile=p,coverage=function() return {} end}) e(stipple,m,{pile=p,pressure="x"}) e(stipple,m,{pile=p,dips=1}) e(stipple,m,{pile=p,drag="x"}) e(stipple,m,{pile=p,drag={}}) e(stipple,m,{pile=p,cluster=true}) e(stipple,m,{pile=p,clip=1}) e(stipple,m,{pile=p,seed=1.5,coverage=0.1,width=20}) e(stipple,m,{pile=p,feather="x"}) print(rand(),wait(0))
e(work,m,{pile=p,coverage=0.1,load_at=function(x,y) return m:blur(3):at(x,y) end}) e(work,m,{pile=p,load_at=function(x,y) error("mine") end})
