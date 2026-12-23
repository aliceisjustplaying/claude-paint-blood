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
n = noise{seed=9, octaves=3, period=166, persistence=0.54, kind="fbm"}
c = worley{seed=12, period=82, jitter=0.7}
local function q(v) return math.floor(v*1000+0.5) end
local a,b,d,u = c:at(380, 195)
print(q(n(132, 97)), q(n:at01(132, 97)), q(a), q(b), q(d), q(u))
local line = below(function(x) return 330 + 135 * n(x, 35) end)
local b = brush("flat", 210)
b:load(pile{{"green earth", 1}, {"raw umber", 1}}, 1)
b:stroke({{40, 350}, {950, 350}}, {clip=line, pressure=1})
