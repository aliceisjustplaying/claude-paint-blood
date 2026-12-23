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
canvas{size=180, aspect=1.5, linen={12,10}, seed=17,
       ground={{pile={{"lead white", 1}}, um=100, apply="knife", texture=0}}}

--@ chunk 2
local mt = {}
function mt.__add(a,b) return setmetatable({x=a.x+b.x},mt) end
function mt.__call(a,n) return a.x*n end
function mt.__lt(a,b) return a.x<b.x end
local a,b=setmetatable({x=7},mt),setmetatable({x=11},mt)
print((a+b)(5), a<b, b<a)
