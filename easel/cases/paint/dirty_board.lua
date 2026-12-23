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
print(palette{dirty=1}) work(m,{pile=p,coverage=1}) work(m,{pile=q,coverage=1}) print(palette()) print(p,q)
--@ chunk 3
work(m,{piles={{p,1},{q,0.5}},second={pile=r},coverage=1}) print(palette()) stipple(m,{pile=r,width=8,coverage=0.4}) print(palette()) b:load(p) b:stroke({{100,100},{900,700}}) print(palette{clean=true})
--@ chunk 4
work(m,{pile=q,fill=true,coverage=0.4,cut_in="round 8"}) print(palette(),wait(0))
