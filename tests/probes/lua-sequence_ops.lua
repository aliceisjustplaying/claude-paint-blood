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
local v = {9,3,6,1}
table.insert(v,2,5)
print(table.remove(v,3))
table.sort(v, function(a,b) return a>b end)
print(table.concat(v,","))
table.move(v,1,3,2)
print(table.concat(v,"/"))
local pack=table.pack("x",nil,"z",false)
print(pack.n,table.unpack(pack,1,pack.n))
