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
D("everywhere", everywhere()); r=rect(100,100,300,200); e=ellipse(600,400,150,90); e1=ellipse(300,500,80)
D("rect",r); D("ellipse",e); D("circle",e1); D("tilt", poly{{100,100},{400,150},{300,500}}); D("smooth", poly({100,100,400,150,300,500,120,300},true))
D("below", below{{0,300},{400,350},{1000,200}}); D("below2", below({{0,300},{400,350},{1000,200}}, 500)); D("belowf", below(function(x) return 300+50*math.sin(x/70) end))
D("above", above{0,300,400,350,1000,200}); D("ribbon", ribbon({{100,600},{300,500},{700,650}}, 40)); D("ribbon2", ribbon({{100,600},{300,500},{700,650}}, {10,60,5}))
--@ chunk 3
D("blur", e:blur(30)); D("blur0", e:blur(0)); D("roughen", e:roughen(20)); D("roughen2", e:roughen(12,30,5,10)); D("offset", e:offset(13)); D("offsetn", e:offset(-20))
D("grow", r:grow(25)); D("shrink", r:shrink(25)); D("rim", e:rim(20)); D("rim2", e:rim(20,15)); D("distance", e:distance()); D("band", e:distance():band(10,40)); D("band2", e:distance():band(10,40,12))
D("soften", e:soften(40)); D("softgr", (e*everywhere():map(function(v) return 0.7 end)):soften(40)); D("invert", e:invert()); D("neg", -e); D("add", r+e1); D("mul", e*e:blur(40)); D("sub", e-e1:grow(200))
D("times", e:times(e:blur(60))); D("timesf", e:times(function(x,y) return x/1000*y/800 end)); D("map", e:blur(30):map(function(v) return v*v*2 end)); D("maskf", mask(function(x,y) return math.sin(x/50)*math.cos(y/60)*2 end))
P("outside", e:at(-50,-50), e:at(2000,2000), e:at(0/0,3), r:area(), tostring(r))
--@ chunk 4
n=noise(); n2=noise{seed=5,octaves=3,period=90,persistence=0.7}; n3=noise{kind="ridged",seed=4294967295,period=120,persistence=0.6}; n4=noise{kind="billow",octaves=0}; n5=noise{kind="plain",warp={100,30},stretch={0.5,3}}
n6=noise{seed=9,warp={80,20,true}}; n7=noise{stretch=2}
for i,q in ipairs{n,n2,n3,n4,n5,n6,n7} do for k=1,12 do local x,y=k*83.7-100,k*k*7.3; P("noise "..i, q(x,y), q:at(x,y), q:at01(x,y)) end end
w=worley(); w2=worley{seed=3,period=25,jitter=0.4}; w3=worley{jitter=7}
for i,q in ipairs{w,w2,w3} do for k=1,12 do local x,y=k*83.7-100,k*k*7.3; P("worley "..i, q(x,y), q:at(x,y)) end end
P("uneven", uneven(12,10,90)); P("uneven2", uneven(9,0,5,0.9,0.8,7)); P("smooth", smoothstep(0,2,0.7), lerp(1,3,0.25), clamp(3), clamp(-1,0,2))
P("tostring", tostring(n), tostring(w), type(n))
P("nested", pcall(function() return mask(function(x,y) return r:grow(3):at(x,y) end) end))
P("nested2", pcall(function() return mask(function(x,y) return rect(1,2,3,4):at(x,y) end) end))
P("nested3", pcall(function() return r:map(function(v) return (-r):at(1,1) end) end))
P("nested4", pcall(function() return r:map(function(v) return (r+r):at(1,1) end) end))
P("nested5", pcall(function() return r:times(function(v) return mask(function() return 1 end):at(1,1) end) end))
P("nested6", pcall(function() return r:map(function(v) return everywhere():at(1,1) end) end))
P("deep", pcall(function() return r:map(function(v) return m.x.y end) end))
for i=1,60 do big=e:blur(i%7+1) end; D("big",big)
