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
o = pile{{"yellow ochre", 2}, {"raw umber", 1}}
r = pile{{"vermilion", 1}, medium=0.32}
local b = brush("flat",79)
b:load(r,1)
b:stroke({{977,5},{977,660}}, {pressure=0.93})
local m=mask(function(x,y)
    local i,j=math.floor(x*.244),math.floor(y*.244)
    if (i>0 and i<243) or j%35>4 or j<4 or j+3>=163 then return 0 end
    return 1
end)
work(m,{pile=o,hand="broad",tool={kind="flat",width=68,hair=1.6,bristles=2},hug=false,ramps={0,0},order="scatter",coverage=.93,length={220,298},angle=.13,scale_at=.3,broken=1,pressure={.9,1},seed=0})
