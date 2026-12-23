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
local count = 0
local m = mask(function(x,y)
    count = count + 1
    return x > 450 and 0.25 or 0.75
end)
local v = m:map(function(x) return 2 * x end)
print("callbacks", count, v:at(50,120), v:at(700,312))
local left = rect(0,0,250,H)
print("area", math.floor(left:area()+0.5), left:at(125,20), left:at(600,140))
