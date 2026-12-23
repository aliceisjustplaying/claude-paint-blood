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
canvas{size=400, aspect=1.25, linen=15, seed=7, ground={{pile={{"lead white",1}}, um=120, apply="knife"}}}
function e(...) local ok,m=pcall(...) if not ok then print(tostring(m):match("[^\n]*")) else print("ok",m) end end
p=pile{{"lead white",1},{"yellow ochre",0.3}} q=pile{{"cobalt blue",1},medium=0.2} r=pile{{"vermilion",2},{"lead white",1},thinner=0.4} b=brush("filbert",20)
--@ chunk 2
for _,k in ipairs{"round","sable","flat","hog","filbert","fan","rigger","liner","badger","blender","stippler"} do local t=brush(k,14) t:load(p,0.7) print(t,t.kind,t.width,t:fullness(),t:mark_width(0.5),t:pressure_for(6)) t:stroke({{100+30*_,100},{140+30*_,700}}) print(t) end
c=brush"flat 9.5" d=brush{kind="fan",width=30,bristles=60,stiffness=0.4,lay=1.3,length=20,hair=1,run=300,pickup=0.2,push=0.1,splay=0.4,ragged=0.3,point=0.2} f=brush{"rigger",3} g=brush{width=8} h=brush(d) print(c,d,f,g,h,brush("0x10 5" and "flat 1e1"))
e(brush,{kind="flat"}) e(brush,{"flat"}) e(brush,{"flat","x"}) e(brush,{"flat",3,foo=1}) e(brush,{kind={},width=3}) e(brush,{kind=5,width=3}) e(brush,{width=5,bristles=-1}) e(brush,{width=5,bristles=0}) e(brush,{width=5,lay=-1}) e(brush,{width=5,hair=0}) e(brush,{width="a"}) e(brush,p) e(brush,"flat nan") e(brush,"  ") e(brush,"flat -3") e(brush,1.5) e(brush,true) e(brush,"flat","x") e(brush,{width=5,stiffness=1/0})
d:load(q,1,{side=0.5}) print(d) d:load(r,0.3,{side=-1,share=0.4,streak=0.7}) print(d) d:load(p,0.3,{streak=1}) d:load(p,0.3,{})
e(d.load,d,p,2) e(d.load,d,p,-0.1) e(d.load,d,p,0/0) e(d.reload,d,p,1/0) e(d.reload,d,p,1.5) e(d.load,d,p,1,{side=2}) e(d.load,d,p,1,{share=-1}) e(d.load,d,p,1,{foo=2}) e(d.load,d,p,1,3) e(d.reload,d,p,1,{side=1}) e(d.load,d,p,1,{side="x"}) e(d.load,d,nil,1) e(d.load,d,p,{})
d:stroke({{100,300},{800,350},{900,600}},{pressure={0.3,1},ramps={0.2,0.3},orient="along",shake=2,swell={1,0.5,1.5}}) print(d)
d:stroke({150,650,850,700},{pressure=0.5,orient=0.7,clip=rect(200,0,500,1000)}) d:stroke({{150,250},{850,250}},{orient="across",ramps=0,clip=ellipse(500,250,200)}) print(d:fullness())
e(d.stroke,d) e(d.stroke,d,{}) e(d.stroke,d,{{1,2}}) e(d.stroke,d,{1,2,3}) e(d.stroke,d,{{1,2},{3}}) e(d.stroke,d,{{1,2},3}) e(d.stroke,d,{1,"x"}) e(d.stroke,d,{{1,2},{3,4}},{foo=1}) e(d.stroke,d,{{1,2},{3,4}},{orient="up"}) e(d.stroke,d,{{1,2},{3,4}},{orient={}}) e(d.stroke,d,{{1,2},{3,4}},{swell=3}) e(d.stroke,d,{{1,2},{3,4}},{swell={1,"a"}}) e(d.stroke,d,{{1,2},{3,4}},{clip=3}) e(d.stroke,d,{{1,2},{3,4}},{pressure="hard"}) e(d.stroke,d,{{1,2},{3,4}},{pressure={1}}) e(d.stroke,d,{{1,2},{3,4}},4)
d:touch(300,500) d:touch(400,500,{pressure=1,drag={20,10},twist=0.5,angle=1,clip=rect(390,490,200,100)}) d:touch(-20,500) e(d.touch,d) e(d.touch,d,1) e(d.touch,d,1,2,{foo=1}) e(d.touch,d,1,2,{drag="x"}) e(d.touch,d,"a",2)
d:wipe() print(d:fullness()) d:wipe(1) print(d) e(d.wipe,d,"x") e(d.mark_width,d) e(d.pressure_for,d) print(d.dust~=nil,d.nothing) print(clock and clock())
