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
--@ chunk 2
local function e(...) local ok,m=pcall(...) print(ok,m,type(m)) end
e(lerp,"a") e(lerp,1,2) e(lerp,{},1) e(uneven,-1,2,3) e(uneven,1.7,2,3) e(uneven,"3",2,3) e(uneven,{},2)
e(brush) e(brush,"round") e(brush,"round 0") e(brush,"round",5) e(brush,"rond",5) e(brush,3)
p=pile{{"lead white",1}} e(p.add,1) e(p.add) e(p.add,p,{}) e(function() p:add(3) end) e(function() p:foo() end)
b=brush("filbert",20) print(b,b.width,b.kind,b.foo)
e(b.load,p) e(function() b:load() end) e(function() b:load(3) end) e(function() b:load(b) end)
e(function() b:load(p,"x") end)
e(function() b.foo=1 end)
e(function() return b+1 end) e(function() return b() end) e(function() return #b end)
