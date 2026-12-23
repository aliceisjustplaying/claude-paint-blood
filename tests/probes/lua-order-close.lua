--@ engine 9
--@ chunk 1
canvas{size=120, aspect=1, linen={11,12}, seed=4,
       ground={{pile={{"lead white",1}}, um=80, apply="knife", texture=0}}}
--@ chunk 2
local tab = {}
tab.z = 1
tab[3] = 2
tab[false] = 3
tab.a = 4
tab[1] = 5
local keys = {}
for k in pairs(tab) do keys[#keys+1]=tostring(k) end
print("keys", table.concat(keys,","))
local n = 0
do
  local h <close> = setmetatable({}, {__close=function() n=n+1 end})
end
print("closed",n)
