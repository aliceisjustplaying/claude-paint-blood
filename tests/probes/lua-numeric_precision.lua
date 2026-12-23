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
local x=9007199254740993
print(x > 9007199254740992.0, x == 9007199254740992.0)
print(math.maxinteger+1 == math.mininteger)
print(math.type(3), math.type(3.0), math.tointeger("3.0"), math.tointeger(2.5))
print(tonumber("ff", 16), tonumber("  -12 "), tonumber("0x1.8p1"), tonumber("eleven"))
print(0x20, 0x1.8p1, .125e+2, 5.e-1)
