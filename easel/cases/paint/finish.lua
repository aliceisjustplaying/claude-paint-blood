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
e(varnish,{coats=-1}) e(varnish,{foo=1}) e(varnish,{seed=-1}) e(varnish,3) e(cracks,{foo=1}) e(cracks,{dirt="a"})
b:load(p,1) b:stroke({{100,300},{900,350}}) k=knife{width=50} k:load(q,1) k:lay({{200,100},{700,600}}) e(varnish) e(cracks) e(relief) e(relief,"x") print(drying(500,325)) print(wait(60*24*365)) print(drying(500,325)) varnish{coats=0.5,vary=0.2,seed=4} print(wait(0)) varnish() cracks{island_mm=20,corners=false,dirt=0.5,seed=9} print(wait(0)) relief() relief(0.03,0.01) print(wait(0))
