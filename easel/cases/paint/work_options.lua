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
work(m,{pile=p,tool="flat 30",length={60,120},coverage=1.5,angle=function(x,y) return x/300 end,angle_jitter=0.3,hug=false,load_at=function(x,y) return y/600 end,streak=0.8,second={pile=q,load=0.6,side=0.7,share=0.4,streak=0.2},seed=99,mix_jitter=0.2}) print(wait(0))
--@ chunk 3
work(m,{piles={{p,function(x,y) return x/1000 end},{q,0.3},{r,function(x,y) return y>400 and 1 or 0 end}},tool="filbert 18",scale_at=function(x,y) return 0.5+x/700 end,coverage=1.2,fill=true,order="down"}) print(wait(0),rand())
--@ chunk 4
work(m,{piles={{p,1}},cut_in="round 6",pressure={0.4,0.6},orient="along",dips={3,0.5,0.2},scrub=2,ramps={0.3,0.1},shake=0,curve={0.2,0.9},cross=0.4,drift={0.5,80},tail=0.4,broken=0.5,swell=0.4,clump=0.9,order="across",threshold=0.6}) print(wait(0))
