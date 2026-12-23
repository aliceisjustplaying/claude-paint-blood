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
p=pile{{"lead white",1},{"yellow ochre",0.3}} q=pile{{"cobalt blue",1},medium=0.2} m=rect(200,200,600,400)
w=world{horizon=300} a=w:spot_at(-1,8) w1,id=w:place(a,body.block(a:p(0,0.75),a:size(1,1.5,1),1)) w1=w1:layer("grass",rect(0,500,1000,100),"ground") v=w1:view()
--@ chunk 2
work(m,{pile=p,visible=1,coverage=1}) work(m,{pile=q,behind=1,coverage=0.5}) stipple(m,{pile=q,at=8,width=8}) blend(m,{visible="ground"}) work(everywhere(),{pile=p,visible={"sky",id},clip=rect(0,0,500,900),coverage=0.6}) work(m,{pile=p,visible="grass",behind=rect(0,0,500,900),coverage=1})
work(rect(0,0,60,60),{pile=p,visible=1}) work(m,{pile=p,hand="glaze",visible="water"})
e(work,m,{pile=p,visible="zz"}) e(work,m,{pile=p,behind=9}) e(work,m,{pile=p,at="x"}) e(work,m,{pile=p,visible=1,view=3}) e(stipple,m,{pile=p,visible={}}) work(m,{pile=p,visible="ground",view=w:view(),coverage=0.3}) print(rand(),wait(0))
