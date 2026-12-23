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
local function never() error("unused branch") end
print(false and never(), true or never(), nil or 0, not "", not 0)
print(2^3^2, -2^2, (-2)^2, 2^-2)
print(-11 // 4, -11%4, 11 // -4, 11%-4)
print(4 | 2 & 1, 4 ~ 2, 1 << 4, 32 >> 3, ~5)
print("v" .. 1+2 .. "#" .. (3 * 4))
