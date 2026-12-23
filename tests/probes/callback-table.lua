--@ engine 9
--@ chunk 1
canvas{size=120, aspect=1, linen={11,12}, seed=4,
       ground={{pile={{"lead white",1}}, um=80, apply="knife", texture=0}}}
--@ chunk 2
local n = 0
local callbacks = {
  hit = function()
    n = n + 1
    return n % 2
  end
}
local m = mask(function(x, y) return callbacks.hit() end)
print("visits", n)
