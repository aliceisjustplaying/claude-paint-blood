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
local s=string.char(65,0,66,0,67)
print(#s, s:byte(1,-1))
print(s:find("\0B",1,true))
local t,n=s:gsub("%z","-")
print(t,n,t==string.reverse("C-B-A"))
local b=string.char(0,127,128,255)
print(#b,b:byte(1,-1))
print(b:sub(-2):reverse():byte(1,-1))
print(utf8.len(b))
