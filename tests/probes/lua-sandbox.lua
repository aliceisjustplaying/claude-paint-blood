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
print(io, os, debug, require, loadfile, dofile, collectgarbage)
print(type(math), type(string), type(utf8), type(table), type(print))
print(_VERSION)
local function show(t,name)
    if type(t) ~= "table" then return end
    local keys={}
    for k,v in pairs(t) do
        local key = k
        if type(v)~="function" then key=key.."="..type(v) end
        keys[#keys+1]=key
    end
    print(name, #keys, table.concat(keys," "))
end
show(_G,"_G")
for key,value in pairs(_G) do
    if value~=_G and type(value)=="table" then show(value,key) end
end
