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
local a,b = {},{}
local t = {[b]="object2",[true]="on",[2.5]="fraction",[-1]="minus",[false]="off",z="z",a="a",[a]="object1"}
local out={}
for k,v in pairs(t) do out[#out+1]=v end
print(table.concat(out,","))
print(t[2.5],t[-1.0],t[3])
