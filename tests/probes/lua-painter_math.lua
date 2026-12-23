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
print(clamp(-1),clamp(2),clamp(10,4,8),lerp(1,5,0.25))
print(smoothstep(0,1,0),smoothstep(0,1,0.5),smoothstep(0,1,1))
local picks={2,3,7}
local function dosage(x)
    local t=0
    for _,p in ipairs(picks) do t=t+smoothstep(x-4,x+4,p) end
    return t
end
print(string.format("%.3f",dosage(5)))
