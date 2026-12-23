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
local t = {name="brush"}
t.self=t
a = {t,t}
alias = a[1]
print(a[2] == t,rawequal(t,t.self))
--@ chunk 3
a[2].name="loaded"
print(alias.name, alias.self == a[1])
print(tostring({}), tostring(function() end))
