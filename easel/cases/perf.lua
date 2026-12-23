--@ engine 9
--@ knife-skim
--@ limbs-join-nearest
--@ reload-finite
--@ palette-carried-paint
--@ glaze-film
--@ liquid-film-levels
--@ sealed-drawing-guide
--@ drawing-optics
--@ full-palette-refuses
--@ blend-at-masks
--@ blend-feather
--@ brush-skim
--@ rag-lift
--@ pastel-current-heap
--@ calls-agree
--@ drain
--@ material 1
--@ chunk 1
canvas{size=400, aspect=1.25, linen=15, seed=7, ground={{pile={{"lead white",1}}, um=120, apply="knife"}}}
--@ chunk 2
S=1000/160; NX,NY=160,128
function D(name, m)
  local t={}
  for y=0,NY-1 do for x=0,NX-1 do t[#t+1]=string.format("%.6g", m:at((x+0.5)*S,(y+0.5)*S)) end end
  print(name, m, m:area()); print(name.." px\t"..table.concat(t," "))
end
function show(v, d)
  d=d or 0
  if type(v)=="table" and d<6 then
    local s={}
    for k,x in pairs(v) do s[#s+1]=tostring(k).."="..show(x,d+1) end
    return "{"..table.concat(s,", ").."}"
  end
  return math.type(v)=="float" and string.format("%.6g",v) or tostring(v)
end
function P(name, ...) local r=table.pack(...); local s={}; for i=1,r.n do s[i]=show(r[i]) end; print(name, table.concat(s," | ")) end
m=ellipse(500,400,300,200)
--@ chunk 3
a=mask(function(x,y) return x*y/800000 end)
--@ chunk 4
b=m:map(function(v) return v*0.5 end)
--@ chunk 5
n=noise{period=80}; c=mask(function(x,y) return n:at01(x,y)*m:at(x,y) end)
--@ chunk 6
d=m:distance(); for i=1,10 do d=m:roughen(10,40,i) end
--@ chunk 7
for i=1,40 do d=(m*c+b)-a end
--@ chunk 8
fo=form{body.ellipsoid({500,400,0},{250,200,150}),{body.block({200,200,0},{200,200,80}):rough(5,40)},light={}}
--@ chunk 9
e=fo:mask(function(s) return s.lit*0.5+s.shade.sky*0.3 end)
--@ chunk 10
w=world{horizon=300, ground=function(x,z) return 0.2*math.sin(x/6) end, water={level=0}}; s=w:spot_at(-1,8); w1=w:place(s, body.block(s:p(0,0.75), s:size(1,1.5,1), 1))
--@ chunk 11
v=w1:view()
--@ chunk 12
q=v:mask(function(p) return p.lit*0.5+(p.what=="ground" and 0.2 or 0) end)
--@ chunk 13
for i=1,5 do z=v:visible("bodies"); z=v:behind(1); z=v:contact_shadow() end
--@ chunk 14
o=outline{{200,200},{400,150},{600,250,"c"},{500,500},{250,450},seed=3}; for i=1,5 do z=o:offset(i*5):mask(); z=o:band(8) end
