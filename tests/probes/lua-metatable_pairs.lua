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
local backing={b=2,a=1}
local mt={
    __index=backing,
    __newindex=function(_,k,v) backing[k]=v*2 end,
    __pairs=function() return pairs(backing) end
}
local t=setmetatable({},mt)
t.c=7
print(t.a,t.c,rawget(t,"c"))
for k,v in pairs(t) do print(k,v) end
