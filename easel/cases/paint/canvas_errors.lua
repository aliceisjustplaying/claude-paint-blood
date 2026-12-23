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
function e(...) local ok,m=pcall(...) if not ok then print(m) else print("ok",m) end end
local G={{pile={{"lead white",1}},um=100,apply="knife"}}
e(pile,{{"lead white",1}}) e(brush,"flat 3") e(function() local b=brush("flat 3") b:stroke({{1,2},{3,4}}) end) e(wait,3) e(drying,1,2) e(mix,{}) e(canvas) e(canvas,{}) e(canvas,3) e(canvas,{foo=1}) e(canvas,{size=10}) e(canvas,{size=400}) e(canvas,{size=400,aspect=9}) e(canvas,{size=400,aspect=1}) e(canvas,{size=400,aspect=1,linen=1}) e(canvas,{size=400,aspect=1,linen={10}}) e(canvas,{size=400,aspect=1,linen="x"}) e(canvas,{size=400,aspect=1,linen=10}) e(canvas,{size=400,aspect=1,linen=10,ground={}}) e(canvas,{size=400,aspect=1,linen=10,ground={1}}) e(canvas,{size=400,aspect=1,linen=10,ground={{}}})
local function g(t) local x={pile={{"lead white",1}},um=100,apply="knife"} for k,v in pairs(t) do if v==0 then v=nil end x[k]=v end e(canvas,{size=400,aspect=1,linen=10,ground={x}}) end
g{um=0} g{um=1} g{um="a"} g{apply=0} g{apply="spoon"} g{absorbent="yes"} g{foo=1} g{pile={{"zz",1}}} g{pile={}} g{texture="q"} g{apply={}}
e(canvas,{size=400,aspect=1,linen=10,raw="silk"}) e(canvas,{size=400,aspect=1,linen=10,raw="linen",ground=G}) e(canvas,{size=400,aspect=1,linen=10,paper={}}) e(canvas,{size=400,aspect=1,raw="linen",paper={}}) e(canvas,{size=400,aspect=1,paper=3}) e(canvas,{size=400,aspect=1,linen=10,ground=G,seed=-2}) e(canvas,{size=400,aspect=1,linen=10,ground=G,seed="a"})
local function P(t) e(canvas,{size=400,aspect=1,paper=t}) end
P{foo=1} P{grammage=1} P{fiber=99} P{felt=3} P{felt={foo=1}} P{felt={cell=0/0}} P{laid=5} P{laid={foo=1}} P{laid={chain=1/0}} P{tone=3} P{tone={{"zz",1}}} P{calender=2} P{stiffness=1} P{fiber_width="a"}
e(work,1,{}) e(work) e(varnish) e(relief) e(cracks) e(soaked,1,2) print(palette())
e(canvas,{size=400,aspect=1.3,linen=10,ground=G}) e(canvas,{size=400,aspect=1,linen=10,ground=G}) print(H)
