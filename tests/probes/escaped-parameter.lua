--@ engine 9
--@ chunk 1
canvas{size=120, aspect=1, linen={11,12}, seed=4,
       ground={{pile={{"lead white",1}}, um=80, apply="knife", texture=0}}}
--@ chunk 2
local first
local last
local values = mask(function(x,y)
  if first == nil then first = function() return x end end
  last = x
  return 0
end)
print("distinct", first() ~= last)
