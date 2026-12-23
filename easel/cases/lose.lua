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
p=pile{{"cobalt blue",1},{"lead white",0.5},medium=0.1}; p2=pile{{"yellow ochre",1}}; m=ellipse(500,400,300,200)
C={} function dry(k) local s={}; for i=1,40 do s[i]=drying(i*24,400) end; P("dry "..k, table.concat(s," ")) end
P("lose", lose(m,{pile=p})); dry(1); P("rnd", rand(), math.random(100))
P("lose2", lose(m,{pile=p,where="soft",tool="flat 12",reach={5,20},load=0.6,pressure={0.8,0.3},every=2,seed=9})); dry(2)
P("lose3", lose(rect(100,100,300,200),{pile=p2,where={found=0.5,soft=0.2,lost=0.3},angle=0.7})); P("lose4", lose(rect(600,100,300,200),{pile=p2,where=function(x,y) return x/1000 end,tool={kind="filbert",width=9,run=30}})); P("lose5", lose(rect(600,500,300,200),{pile=p2,where=noise{period=60}})); P("lose6", lose(m,{pile=p,where=m:blur(50),seed=3})); P("lose7", lose(m,{pile=p,where={quality="firm"},seed=3})); P("lose0", lose(rect(-500,-500,10,10),{pile=p}))
P("clock", wait(0), palette())
--@ chunk 3
o=outline{{200,200},{400,150},{600,250,"c"},{500,500},{250,450}}; b=brush("round",6); b:load(p,0.7)
P("painted", o:paint(b)); P("painted2", o:offset(30):paint(b,{pressure=0.6,shake=0.8,dip={p2,0.5},every=2,ramps={0.1,0.3},clip=rect(0,0,500,800)})); P("b", b); dry(3)
b1=body_of{spine={{300,600},{500,650},{700,600}},widths={60,120,40}}; P("painted3", b1:paint(b,{dip={p}})); P("b", b, wait(5))
P("kn", pcall(function() return o:paint(knife{},{dip={p,0.4}}) end))
