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
p=pile{{"cobalt blue",1},{"lead white",0.5},medium=0.1}; p2=pile{{"yellow ochre",1}}; b=body.ellipsoid({500,400,0},{250,200,150}); f=form{b,{body.block({200,200,0},{200,200,80})},light={}}
calls=0
work(ellipse(500,400,250,200),{pile=p,tool="filbert 14",coverage=0.6,angle=function(x,y) calls=calls+1; return x/300+y/500 end}); P("calls",calls)
work(ellipse(500,400,250,200),{pile=p2,tool="filbert 10",coverage=0.5,angle=f:field("fall")}); work(ellipse(500,400,250,200),{pile=p2,tool="flat 10",coverage=0.3,angle=f:field("edge",6),load_at=noise{period=90},scale_at=function(x,y) return 0.6+y/1600 end})
work(rect(100,100,200,200),{pile=p,tool="flat 10",coverage=0.4,angle=f:field("across"),edge={found=0.4,soft=0.3,lost=0.3}}); stipple(rect(600,100,300,200),{pile=p2,width=8,coverage=function(x,y) calls=calls+1; return (x-600)/300 end}); P("calls",calls)
P("errs", pcall(work,rect(1,2,300,400),{pile=p,angle=function() return "x" end}), pcall(work,rect(1,2,300,400),{pile=p,angle={}}), pcall(work,rect(1,2,300,400),{pile=p,load_at=function() end}), pcall(work,rect(1,2,300,400),{pile=p,load_at="x"}), pcall(work,rect(1,2,300,400),{pile=p,angle=function() return rect(1,2,3,4):at(1,1) end}))
P("view", pcall(work,rect(1,2,300,400),{pile=p,visible="sky"}), pcall(work,rect(1,2,300,400),{pile=p,at=3,view=4}), pcall(work,rect(1,2,300,400),{pile=p,at=3,view=p}))
--@ chunk 3
w=world{horizon=300}; a=w:spot_at(-1,8); w1=w:place(a, body.block(a:p(0,0.75), a:size(1.5,1.5,1), 1)); w1=w1:layer("grass",rect(0,500,1000,100),"ground"); v=w1:view()
work(everywhere(),{pile=p2,tool="flat 16",coverage=0.5,behind=1,visible={"ground","sky"}}); work(everywhere(),{pile=p,tool="flat 16",coverage=0.4,at=5,view=v}); stipple(everywhere(),{pile=p,width=9,coverage=0.4,visible={"grass",rect(0,0,300,300):distance()}}); work(everywhere(),{pile=p,tool="flat 16",coverage=0.3,behind={rect(400,0,300,800),"grass"}})
local s={}; for j=1,20 do for i=1,20 do s[#s+1]=drying(i*49,j*39) end end; P("dry", table.concat(s," "))
for i=1,40 do local q=w1:view(); local u=q.form:field("fall"); local z=q.form; keep=z end; P("kept", keep, keep:sample(a.x,a.y-a:m(0.5)))
