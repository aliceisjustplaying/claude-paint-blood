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
local band = body_of{spine={{445,150},{450,295},{510,590}}, widths={60,90,80}, limbs={{{500,350},{550,380},{560,430},widths={50,42,26}}}, size=250, char="soft", seed=93}
local m = band:mask()
local p = pile{{"raw umber", 1}, {"cobalt blue", 1}}
local b = brush("round", 22)
print(band, #band:path(), #band:corners(), #band:strokes(), #band:paths(), band.closed)
local n = band:paint(b, {dip={p,.72}, every=9, shake=.21, ramps={.15,.3}})
local x,y,tx,ty,nx,ny=band:at(.391)
print("at",string.format("%.5f %.5f %.4f %.4f %.4f %.4f",x,y,tx,ty,nx,ny))
print("n",n,"m",m,band:band(11,.61))
print("drag", lose(m,{pile=p, seed=5, every=7.8, where=function(x,y) return y/500 end, angle=.4, pressure={.43,.2}}))
