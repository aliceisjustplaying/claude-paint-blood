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
local methods = {weight=3}
function methods:describe() return "value="..self.value end
local mt = {
    __index=methods,
    __len=function(t) return t.weight*2 end,
    __tostring=function(t) return t:describe() end
}
local obj=setmetatable({value=12},mt)
print(obj.weight, obj:describe(), #obj, tostring(obj), rawget(obj,"weight"), rawlen(obj))
print(getmetatable(obj)==mt)
