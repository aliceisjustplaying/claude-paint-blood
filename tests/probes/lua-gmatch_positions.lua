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
local function find(s,p,i)
    local a={}
    for v in s:gmatch(p,i) do a[#a+1]="[" .. v .. "]" end
    return table.concat(a,",")
end
print(find("a2b56c","%d*"))
print(find("a^ab^d","^%a"))
print(find("abc","()",-2))
print(find("a1b2","%d",9))
