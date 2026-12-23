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
print(p,q,r) print(p.medium,p.thinner,r.thinner,q.medium,p.foo)
for _,x in ipairs(r:parts()) do print(x[1],x[2]) end
print(pile{{"lead white",1},blot=0.2},pile{{"lead white",1},turps=0.3,oil="walnut",name="sky"},pile{{"bone black",1},oil="poppy",medium=0.1,thinner=0.25})
print(pile{{"lead white",1},{"lead white",2},{"cobalt blue",0.125}})
e(pile) e(pile,1) e(pile,{}) e(pile,{1}) e(pile,{{1}}) e(pile,{{"lead white"}}) e(pile,{{"lead white","x"}}) e(pile,{{"lead white",0}}) e(pile,{{"lead white",-1}}) e(pile,{{"lead whit",1}}) e(pile,{{{},1}}) e(pile,{{"lead white",1/0}})
e(pile,{{"lead white",1}},{medium=1}) e(pile,{{"lead white",1},medium=2}) e(pile,{{"lead white",1},medium="a"}) e(pile,{{"lead white",1},blot=0.6}) e(pile,{{"lead white",1},blot=0.1,medium=0.1}) e(pile,{{"lead white",1},turps=1})
e(pile,{{"lead white",1},thinner="a"}) e(pile,{{"lead white",1},thinner=0.95}) e(pile,{{"lead white",1},oil="olive"}) e(pile,{{"lead white",1},oil={}}) e(pile,{{"lead white",1},name={}}) e(pile,{{"lead white",1},color=3}) e(pile,{{"lead white",1},name=5})
e(pile,{{"lead white",3e38},{"cobalt blue",3e38}})
print(mix{{p,1},{q,0.5}}) print(mix{{p},{r,2},name="warm"}) m=mix{{q,3},{r,1}} print(m)
e(mix) e(mix,{}) e(mix,{1}) e(mix,{{p,0}}) e(mix,{{p,"a"}}) e(mix,{{1,1}}) e(mix,{{}}) e(mix,{{p,1},foo=1}) e(mix,{{p,3e38},{q,3e38}}) e(mix,{{b,1}})
print(palette()) print(p:add{{"cobalt blue",0.2}},p) print(p:add{{"lead white",1},medium=0.3}) print(p.medium,#p:parts())
e(p.add,p,{{"lead white",1},medium=1}) e(p.add,p,{{"no such",1}}) e(p.add,p,{{"lead white",1},thinner=1}) e(p.add,p,{{"lead white",1e39}}) e(p.add,p,{{"lead white",3e38}})
print(palette{dirty=0.5}) b:load(p,0.5) b:load(q,0.8) b:reload(r,0.4) print(palette()) print(p,q,r)
print(palette{clean=true}) e(palette,{dirty=2}) e(palette,{dirty="x"}) e(palette,{foo=1}) e(palette,{set_out=3}) e(palette,{set_out={"nope"}}) e(palette,{scrape=1}) e(palette,{scrape={1}}) e(palette,{scrape={"zz"}}) e(palette,{scrape={b}}) e(palette,3)
print(palette{scrape={p,"sky"}}) print(p) b:load(p) print(palette())
print(palette{set_out={"lead white","cobalt blue"}}) e(pile,{{"vermilion",1}}) print(pile{{"cobalt blue",1}}) e(p.add,p,{{"vermilion",1}}) print(palette{set_out={}})
for i=1,20 do local ok,m=pcall(pile,{{"lead white",i},name="n"..i}) if not ok then print(tostring(m):match("[^\n]*")) end end
e(b.load,b,p) e(mix,{{p,1},{q,1}}) e(palette,{scrape={"n1","n2"}}) print(palette())
print(setmetatable({{"lead white",1}},{__index={medium=0.25}}) and pile(setmetatable({{"lead white",1}},{__index={medium=0.25}})))
print(p==p,p==q,p~=nil,type(p))
