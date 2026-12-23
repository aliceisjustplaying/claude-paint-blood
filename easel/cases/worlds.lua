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
w0=world{}; P("w0", w0, w0.horizon, w0.eye, w0.bodies)
w=world{horizon=300, eye=1.7, fov=50, sun={azimuth=60,elevation=28}, visibility=900, backdrop=400, water={level=-0.4, ripple={0.1,1.2,0.4,3}}, ground=function(x,z) return 0.5*math.sin(x/6)+0.4*math.cos(z/9)-0.3 end}
wn=world{horizon=300, sun={elevation=-5}, view={100,50,800,600}}
P("w", w, wn)
a=w:spot_at(-1,8); c=w:spot_at(2,14); d=w:spot_bed(0,20); P("spots", a, c, d, a.x,a.y,a.s,a.z,a.at, w:spot(500,600), w:spot(500,20)); P("spot m", a:p(1,2), a:p(1,2,0.5), a:m(1.5), a:size(1,2,3))
for _,p in ipairs{{500,600},{200,420},{800,350},{500,100},{950,790}} do P("ground", w:to_ground(p[1],p[2]), w:height(p[1],p[2],1.8), w:shadow_angle(p[1],p[2]), wn:to_ground(p[1],p[2]), wn:shadow_angle(p[1],p[2])) end
P("w misc", w:project(1,2,10), w:project(1,2,-1), w:scale_at(12), w:aerial(300), w:ground_at(3,9), w:is_water(3,9), w:is_water(0,14), w:sun_canvas(), wn:sun_canvas(), w0:sun_canvas())
P("line", w:line{{-3,6},{0,12},{4,30}}); P("line2", w:line{{-3,6},{0,12}}); P("recede", w:recede({-2,6},{0.5,4},5))
D("ribbon", w:ribbon({{-3,4},{0,12},{4,30}},1.5)); D("ribbonf", w:ribbon({{-3,4},{0,12},{4,30}},function(t) return 2-t end))
w1,i1=w:place(a, body.block(a:p(0,0.75), a:size(1,1.5,1), 1)); w2,i2=w1:place(c, body.ellipsoid(c:p(0,1), c:size(1,1,1))); w3,i3=w2:proxy(w:spot_at(-2,12), body.ellipsoid({a.x,a.y,a.z},{90,90,90}))
w4,l1=w3:layer("trees", rect(300,200,300,150):blur(20), 30); w5,l2=w4:layer("grass", rect(0,500,1000,60), "ground"); w6,l3=w5:layer("hill", ellipse(700,300,200,60), {500,600}); w7,l4=w6:layer("fog",everywhere():map(function() return 0.3 end), c)
P("placed", w1,i1,w2,i2,w3,i3,w4,l1,w5,l2,w6,l3,w7,l4, w7.bodies, w.bodies)
P("layer errs", pcall(function() return w:layer(3,4,5) end), pcall(function() return w:layer("sky",4,5) end), pcall(function() return w:layer("x",4,5) end), pcall(function() return w:layer("x",rect(1,2,3,4)) end), pcall(function() return w:layer("x",rect(1,2,3,4),{500,20}) end))
--@ chunk 3
v=w7:view(); vn=wn:view()
P("view", v.form, v.form.parts, v:part(1), v:part(2), v:part(3), v:layers(), vn.form)
pts={{500,600},{200,420},{800,350},{500,100},{950,790},{a.x,a.y-a:m(0.7)},{c.x,c.y-c:m(1)},{c.x,c.y+c:m(0.6)},{a.x,a.y+a:m(0.5)},{50,20}}
for _,p in ipairs(pts) do local x,y=p[1],p[2]
  P("at", v:at(x,y)); P("what", v:what(x,y), v:cast(x,y), v:ground_depth(x,y)); P("mirror", v:mirror(x,y)); P("seen", v:seen(x,y)); P("vn", vn:at(x,y), vn:what(x,y), vn:seen(x,y)); P("vform", v.form:sample(x,y)) end
--@ chunk 4
for _,m in ipairs{"sky","land","water","shadows","contact","reflections","bodies_mask"} do D(m, v[m](v)); D(m.." n", vn[m](vn)) end
D("contact1", v:contact(1.2)); D("refl1", v:reflections(2)); D("refl2", v:reflections{1,3}); D("bodies1", v:bodies_mask(1)); D("bodies2", v:bodies_mask{2})
D("vmask", v:mask(function(p) return p.lit*0.5+(p.what=="ground" and 0.2 or 0)+(p.body or 0)*0.1+math.min(p.dist,50)/500+p.n[2]*0.1+p.at[1]*0.01+p.shade.sky*0.1 end))
D("vfl", v.form:lit()); D("vfm", v.form:mask(function(s) return (s.z+8000)/20000 end))
--@ chunk 5
for i,x in ipairs{"sky","ground","water","surface","bodies","layers","trees","grass",1,2.0,{"trees",1},{"surface",2}, rect(0,0,500,800), {1,rect(0,0,500,800),{"fog"}}} do D("visible "..i, v:visible(x)); D("front "..i, v:front(x)); D("behind "..i, v:behind(x)) end
D("at_depth", v:at_depth(10)); D("at_depth2", v:at_depth(c)); D("at_depth3", v:at_depth{500,600}); D("between", v:between(5,20)); D("between2", v:between(a,c)); D("cs", v:cast_shadow()); D("cs2", v:cast_shadow{soft=4,from=1}); D("cs3", v:cast_shadow{from={2,3}}); D("co", v:contact_shadow()); D("co2", v:contact_shadow{reach=1.5,from=2})
P("errs", pcall(function() return v:visible("zz") end), pcall(function() return v:visible(9) end), pcall(function() return v:visible(1.5) end), pcall(function() return v:front(-1) end), pcall(function() return v:behind(nil) end), pcall(function() return vn:visible("zz") end), pcall(function() return v:at_depth("x") end), pcall(function() return v:at_depth{500,20} end), pcall(function() return v:cast_shadow{x=1} end), pcall(function() return v:contact_shadow(3) end), pcall(function() return v:reflections("x") end), pcall(function() return v:mask(3) end), pcall(function() return v:part() end))
