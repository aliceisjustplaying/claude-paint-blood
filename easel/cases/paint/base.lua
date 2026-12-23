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
print(1,2.5,"a",nil,true,{} ~= nil) print() print(rand(),rand(5),rand(2,3),randn(),randn(5),randn(5,0.1))
print(math.random(),math.random(6),math.random(3,9),math.random(0),math.random(-5,5),math.random(1,1<<40)) math.randomseed(42) print(math.random(),rand()) math.randomseed(3.0) print(rand())
e(math.random,3,1) e(math.random,1,2,3) e(math.random,1.5) e(math.random,"x") e(math.random,{}) e(math.randomseed,-1) e(math.randomseed,"a") e(math.randomseed)
print(#tubes()) for i,n in ipairs(tubes()) do io=n if i<9 then print(n) end end
print(smoothstep(0,1,0.3),lerp(1,3,0.25),clamp(5),clamp(-1,0,2),clamp(0.5,0.6,0.9)) e(smoothstep,1) e(clamp) e(clamp,"0.5")
print(table.concat(uneven(7,0,100)," ")) print(table.concat(uneven(5,3,9,0.2,0.8,11)," ")) e(uneven,3,1,2,nil,nil,-4) e(uneven,3,1,2,nil,nil,5000000000)
print(wait(30),wait(0),wait(2.5),wait(60*24*3)) e(wait,-1) e(wait,1e9) e(wait) e(wait,"3") e(wait,{}) e(wait,0/0)
print(drying(500,400)) e(drying,1) e(drying,"a",2) print(drying(-50,99999))
print(rand("0.5"),rand(nil)) e(rand,{}) e(randn,"q")
local old=tostring tostring=function(v) return "<"..type(v)..">" end print(1,"x") tostring=old print(1)
print(W,H,math.type(W),math.type(H))
