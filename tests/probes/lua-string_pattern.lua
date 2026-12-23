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
local text="red=12, umber=5, white=13"
local out={}
for k,v in text:gmatch("(%a+)=(%d+)") do
    out[#out+1]=k .. ":" .. (tonumber(v)+1)
end
print(table.concat(out,";"))
print(text:match("^([%a]+)=(%d+)"))
print(text:find("umber=(%d+)"))
print(("x(outer(inner))y"):match("%b()"))
