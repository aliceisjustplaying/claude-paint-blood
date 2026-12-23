--@ engine 9
--@ chunk 1
canvas{size=120, aspect=1, linen={11,12}, seed=4,
       ground={{pile={{"lead white",1}}, um=80, apply="knife", texture=0}}}
--@ chunk 2
local zero = noise{kind="plain", seed=5, octaves=0}
local one = noise{kind="plain", seed=5, octaves=1}
print("zero coerced", zero(21,37) == one(21,37))
