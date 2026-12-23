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
print("draws", math.random(1, 1000), math.random(1, 1000))
math.randomseed(77)
local function round(x) return math.floor(x*100000+0.5) end
print(round(rand()), round(rand(4, 9)), round(randn(1.5, 0.4)), math.random(-10000, 10000))
print(table.concat(tubes(), ", "))

--@ chunk 3
print("next", math.random(-5000,5000), math.random(1000))
