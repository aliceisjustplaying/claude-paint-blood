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
k=knife() k2=knife{width=60} print(k,k.width,k2.width,k:fullness(),k.foo,type(k)) e(knife,{width=1}) e(knife,{width=201}) e(knife,{foo=1}) e(knife,3) e(knife,{width="a"})
k2:load(p,1) print(k2:fullness()) k2:lay({{100,200},{800,250}}) print(k2:fullness()) k2:lay({{100,400},{800,450}},{pressure={0.2,0.9},angle=0.3,lift=0.6}) print(k2:fullness())
k:load(q) k:lay({{200,300},{250,600}},{lift=2}) k:lay({{500,500}}) k:scrape({{300,150},{320,700}}) k:scrape({{500,100},{700,700}},{pressure=0.5,angle=1,lift=0.2,edge=50}) print(k:fullness()) k2:load(r,0.3) print(k2:fullness()) k2:wipe() print(k2:fullness(),wait(0))
e(k.load,k) e(k.load,k,p,2) e(k.load,k,p,0/0) e(k.load,k,3) e(k.lay,k) e(k.lay,k,{}) e(k.lay,k,{{1,2}},{foo=1}) e(k.lay,k,{{1,2}},{edge=5}) e(k.scrape,k,{{1,2}},{foo=5}) e(k.scrape,k,{{1,2}},{edge=0.5}) e(k.lay,k,{{1,2}},{lift=0/0}) e(k.lay,k,{{1,2}},{pressure=1/0}) e(k.scrape,k,{{1,2}},{angle=0/0}) e(k.scrape,k,{{1,1e6}}) e(k.lay,k,{{1,2}},{pressure={}}) e(k.lay,b,{{1,2}}) e(k.fullness)
