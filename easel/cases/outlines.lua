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
o=outline{{200,200},{400,150},{600,250,"c"},{500,500},{250,450},seed=3}; o2=outline{{100,600},{300,500},{500,620},{900,560},open=true,char="searching",size=200,lobe=20,edge=5,amount=1.5}; o3=outline{pts={{100,100},{300,120}}}
o4=outline{100,300,300,200,500,320,700,300,closed=false,char="broken",corners={2},seed=11}; o5=outline{{100,100},{800,120},{700,700},corners=true,char="soft",lobe=0}; o6=outline{{100,100},{800,120},{700,700},{100,600},corners=false,corner_angle=20,edge=-1}
b1=body_of{spine={{300,300},{500,350},{700,300}},widths={60,120,40},seed=5}; b2=body_of{spine={{500,400}},widths=200,limbs={{{500,400},{700,600},width=40},{pts={{480,380},{300,200}},widths={50,10}}},blend=1.2,char="firm",amount=0.5,size=150}
for i,q in ipairs{o,o2,o3,o4,o5,o6,b1,b2,b1:inset(12),o:offset(20),o2:offset(-10,1),b2:inset(-8,0)} do
  P("o "..i, q, q.scale, q.closed, q.ramps, q:length(), q:at(0), q:at(0.37), q:at(1)); P("path "..i, q:path()); P("paths "..i, #q:paths()); P("corners "..i, q:corners()); P("strokes "..i, q:strokes())
  if q.closed then D("om "..i, q:mask()) else P("open", pcall(q.mask,q)) end
  D("ob "..i, q:below()); D("oa "..i, q:above()); D("oband "..i, q:band(12)); D("oband2 "..i, q:band(25,0.8)); D("ob2 "..i, q:below(700))
end
P("errs", pcall(outline,{{1,2},{3,4},size=0.5}), pcall(outline,{{1,2},{3,4},lobe=0.2}), pcall(outline,{{1,2}}), pcall(outline,{{1,2},{3,4},zz=1}), pcall(body_of,{}), pcall(body_of,{spine={}}), pcall(body_of,{spine={{1,2}}}), pcall(body_of,{spine={{1,2}},widths="x"}), pcall(body_of,{spine={{1,2}},widths={1,2}}), pcall(body_of,{spine={{1,2}},widths=-1}), pcall(body_of,{spine={{1,2}},widths=3,limbs={{{1,2}}}}), pcall(body_of,{spine={{1,2}},widths=3,limbs={{{1,2},{3,4}}}}), pcall(body_of,{spine={{1,2}},widths=3,limbs={3}}))
P("errs2", pcall(o.band,o,-1), pcall(function() return mask(function() return o:mask():at(1,1) end) end), pcall(function() return -o end), pcall(function() return o..o end), pcall(function() return o==o2 end))
