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
local function q(x) return math.floor(0.5+x*100000) end
print(q(math.cos(math.pi/3)), q(math.sin(math.pi/6)), q(math.atan(-5,2)))
print(q(math.log(81,3)), q(math.exp(1.5)), q(math.sqrt(2)))
print(math.floor(-2.4), math.ceil(-2.4), math.abs(-3), math.max(1,4,6), math.min(7,2))
print(math.modf(5.25))
