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
local closed = {}
local function values(name)
    local mt = {__close=function(t,e) closed[#closed+1]=t.name end}
    return ipairs({1,2,3}), {1,2,3}, 0, setmetatable({name=name},mt)
end
local n=0
for i,v in values("end") do n=n+v end
for i,v in values("break") do n=n+v; break end
print(n,table.concat(closed,","))
