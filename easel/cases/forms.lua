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
b=body.ellipsoid({500,400,0},{150,120,100}); k=body.block({300,300,20},{160,120,90}); k2=body.block({700,500,-30},{200,150,120},20); h=body.half_space({500,400,0},{0,-1,0.3})
P("solids", b, k, k2, h, b:bounds(), k2:bounds(), h:bounds())
t1=k:turn({300,300,20},0.6,0.3,-0.2); t2=b:cut({520,380},{1,0,0.4}); t3=b:cut({520,380,10},{1,0,0.4},7,12); r1=k2:rough(6,40); r2=k2:rough(9,30,5,true); f1=k:facet(9); u=b:union(k2); u2=b:union(k2,60); s=b:subtract(body.ellipsoid({560,340,80},{60,60,60})); s2=b:subtract(k2,25)
P("made", t1,t2,t3,r1,r2,f1,u,u2,s,s2,b+k,b-k)
P("terrain errs", pcall(function() return terrain{area={0,0,50,50},height=function() end}:turn({0,0},1) end), pcall(function() return b+terrain{area={0,0,50,50},height=function() end} end))
g=terrain{area={600,600,900,200},height=function(x,y) if x>850 then return nil end return 30*math.sin(x/40)+y/20 end,step=5,facet=3}
P("terrain", g, g:bounds())
--@ chunk 3
fo=form{b,{k,dist=5},{k2,dist={3,0.1}},g,light={from={-1,-0.8},front=0.6,ambient=0.2,bounce=0.3,bounce_from={0,1,0.2},penumbra=0.1,reach=300,thickness=500,across_parts=true}}
f2=form{t1,{t3,dist={2}},r2,s,light={from={1,-1}}}; f3=form{u2,h}; f0=form{}
for i,q in ipairs{fo,f2,f3,f0} do
  P("form "..i, q, q.parts)
  for _,p in ipairs{{500,400},{300,300},{700,500},{820,300},{870,300},{10,10},{380,380},{-5,4},{640,470}} do
    local x,y=p[1],p[2]
    P("read", q:sample(x,y)); P("read2", q:shade(x,y), q:lit_at(x,y), q:lit_at(x,y,0.5), q:value(x,y), q:fall(x,y), q:across(x,y), q:part(x,y), q:dist(x,y), q:dist(x,y,-3), q:bend(x,y), q:bend(x,y,9), q:edge_angle(x,y), q:edge_angle(x,y,12))
  end
end
P("fields", fo:field("fall"), fo:field("across",3), fo:field("edge"), fo:field("edge",7.25)); P("aerial", aerial(30,100), aerial(-3,0))
--@ chunk 4
D("parts_mask", fo:parts_mask()); D("pm1", fo:parts_mask(2)); D("pm2", fo:parts_mask{1,3}); D("lit", fo:lit()); D("lit2", fo:lit{parts={1,2},soft=0.4}); D("lit0", fo:lit{soft=0}); D("shadow", fo:shadow()); D("shadow2", fo:shadow{parts=3})
D("sil", fo:silhouette()); D("sil2", fo:silhouette{parts={1,4},soft=30}); D("silh", fo:silhouette{soft=2,haze={40,10}}); D("edges", fo:edges()); D("edges2", f2:edges{turn=0.3,step=2,span=8}); D("edgesc", f3:edges{turn=0.2,span=12,concave=true})
D("fmask", fo:mask(function(s) return s.lit*0.5+s.shade.sky*0.3+(s.part==2 and 0.2 or 0)+s.n[1]*0.1+s.z*0.001 end))
P("nest", pcall(function() return fo:mask(function(s) return fo:lit():at(1,1) end) end)); P("nestok", pcall(function() return fo:mask(function(s) return form{b}:value(500,400) end) end))
