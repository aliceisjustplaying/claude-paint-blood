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
local i = 1
local p = {7,11}
p[i],i = p[2],2
i,p[i] = 1,p[i]+3
p[1],p[2] = p[2],p[1]
print(i,p[1],p[2])
local k = 0
local function step() k=k+1; return k end
p[step()],p[step()] = step(),step()
print(p[1],p[2],k)
