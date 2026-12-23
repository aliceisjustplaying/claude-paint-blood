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
local lock = {__metatable="locked"}
local obj = setmetatable({},lock)
local a = pcall(setmetatable, obj, {})
local b = pcall(setmetatable, {}, {__mode="k"})
local c = pcall(setmetatable, {}, {__gc=function() end})
print(getmetatable(obj),a,b,c)
