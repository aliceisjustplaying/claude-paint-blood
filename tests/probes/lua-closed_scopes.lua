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
local seq={}
local mt={__close=function(self,err)
    seq[#seq+1]=self.id .. (err==nil and "." or "!")
end}
local function enter(abort)
    local a <close> = setmetatable({id="a"},mt)
    do
        local b <close> = setmetatable({id="b"},mt)
        if abort then error("leave") end
    end
    local c <close> = setmetatable({id="c"},mt)
    return "ok"
end
print(enter(false),table.concat(seq))
local ok=pcall(enter,true)
print(ok,table.concat(seq))
