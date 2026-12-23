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
local a={}
local b=function() end
local c=rect(5,10,20,30)
local d={}
local t={[c]="mask",[b]="closure",[a]="first",[d]="last",
         [math.cos]="cos",[math.abs]="abs",[string.upper]="upper"}
local s={}
for k,v in pairs(t) do s[#s+1]=v end
print(table.concat(s,","))
