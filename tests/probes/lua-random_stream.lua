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
local function q(x) return math.floor(x*100000+0.5) end
math.randomseed(12)
print(q(rand()), q(rand(4.25)), q(rand(-9,8)), q(randn(2,0.7)))
print(math.random(1,100),math.random(2,2),math.random(-500,10000))
math.randomseed(12)
print(q(rand()), q(math.random()))
--@ chunk 3
print(math.random(100),math.random(100))
