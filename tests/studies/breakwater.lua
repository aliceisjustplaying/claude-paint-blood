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
-- Breakwater, low sun. A warm ground will show through the sea and sky.
canvas{size=280, aspect=1.5625, linen={14,12}, seed=147,
       ground={{pile={{"lead white",12},{"red earth",1},{"yellow ochre",1.4}},
                um=105, apply="knife", texture=0.16}}}

--@ chunk 2
-- The board. Keep the same piles for the clouds, rocks and reflections.
local Wt, Co, Pr = "lead white", "cobalt blue", "Prussian blue"
local Er, Um, Ve = "red earth", "raw umber", "vermilion"
local Ye, Oc, Gr = "chrome yellow", "yellow ochre", "green earth"
cream = pile{{Wt,9},{Ye,0.48},{Oc,0.17}}
apricot = pile{{Wt,7},{Ve,0.9},{Ye,0.95}}
amber = pile{{Ye,3.6},{Ve,1},{Wt,1.9}}
rose = pile{{Wt,3},{Er,0.65},{Ve,0.44}}
mist = pile{{Wt,12},{Co,0.8},{Er,0.85}}
lavender = pile{{Co,1.2},{Wt,6},{Er,1.3}}
slate = pile{{Co,1.5},{Wt,2.3},{Um,1.2},{Er,0.58}}
blue = pile{{Pr,1},{Co,1.25},{Wt,1.45},{Um,0.65}}
jade = pile{{Pr,0.4},{Gr,2},{Oc,0.85},{Wt,3.3}}
deep = pile{{Pr,1.1},{Um,1.5},{Er,0.4}}
ink = pile{{"bone black",2},{Pr,0.3},{Er,0.6}}
russet = pile{{Er,2},{Um,1},{Oc,0.8}}
signal = pile{{Ve,5},{Er,1}}
foam = pile{{Wt,10},{Co,0.45},{Gr,0.7}}
function mass(m,p,w,a,c)
    work(m,{hand="broad", pile=p, tool="flat "..w, angle=a, angle_jitter=0.09,
            coverage=c or 3.0, load=0.72, clip=true, fill=true, seed=math.random(1,999999)})
end
local brushes = {}
function mark(p,w,pts,m,press)
    local b=brushes[w]
    if not b then
        b=brush{kind="flat", width=w, stiffness=0.68, lay=2.8, bristles=38}
        brushes[w]=b
    end
    b:wipe(1)
    b:load(p,1)
    b:stroke(pts,{pressure=press or {0.96,0.61},ramps={0.055,0.14},clip=m})
end
function dash(p,w,x,y,d,h,m)
    mark(p,w,{{x,y},{x+d,y+h}},m)
end
function plane(p,pts,w,a)
    mass(poly(pts),p,w or 24,a or 0)
end

--@ chunk 3
-- Evening sky. Let a few warm streaks cut through the blue.
mass(rect(0,0,W,353),apricot,80,-0.03,3.5)
mass(below({{0,-30},{1000,-30}})*above({{0,135},{340,98},{740,122},{1000,202}}),lavender,72,-0.085,2.1)
for i=1,30 do
    local x=rand(-280,975)
    local y=rand(-15,190)
    dash(i%4==0 and rose or mist,26,x,y,rand(130,420),rand(-25,0))
end
for i=1,20 do
    dash(i%3==0 and cream or apricot,17,rand(-200,950),rand(177,350),rand(105,475),rand(-15,1))
end
-- The far bank and a long, cool cloud.
plane(lavender,{{0,268},{91,276},{142,300},{195,294},{258,320},{468,352},{0,354}},44,0.23)
plane(slate,{{0,296},{92,316},{175,324},{259,345},{268,353},{0,355}},27,0.09)
plane(lavender,{{495,352},{640,329},{750,318},{840,280},{936,298},{1000,283},{1000,360}},32,-0.12)
dash(lavender,26,482,155,583,-44)
dash(rose,16,573,176,438,-42)
dash(apricot,10,558,191,385,-38)
wait(7*24*60)
mass(ellipse(344,243,58,58),cream,40,0.05,4.9)
dash(amber,6,221,288,210,-5)
dash(apricot,10,262,296,135,-5)

--@ chunk 4
-- Cooler water, worked horizontally. Light scatters below the disc.
sea = rect(0,350,W,H-350)
mass(sea,blue,67,0.03,3.0)
mass(rect(0,350,W,74),slate,34,-0.005,2.4)
for i=1,92 do
    local y=rand(355,653)
    local p=({jade,slate,lavender,blue,deep})[math.random(5)]
    dash(p,y<410 and 9 or 18,rand(-100,985),y,rand(46,263),rand(-8,4),sea)
end
wait(8*24*60)
for i=1,73 do
    local y=rand(351,620)
    local w=(y-350)/270
    local x=340+randn(0,22+w*45)
    local p=({rose,apricot,amber,mist})[math.random(4)]
    local d=rand(14,69)+w*37
    dash(p,3+math.floor(w*5),x-d/2,y,d,rand(-2,3),sea)
end
for i=1,42 do
    local y=rand(352,551)
    dash(cream,4,randn(315,26),y,rand(16,60),rand(-1,1),sea)
end
dash(cream,4,160,352,291,1)

--@ chunk 5
-- The breakwater and its facets.
wait(8*24*60)
local rocks={{470,514},{531,488},{564,457},{615,450},{641,406},{679,397},
             {708,360},{809,352},{843,368},{908,362},{950,390},{1000,376},
             {1000,650},{425,650},{388,630},{525,585},{615,537},{560,528}}
mass(poly(rocks),ink,48,-0.51,3.0)
plane(ink,{{484,511},{658,449},{735,381},{800,367},{709,455},{690,518},{808,533},{600,523}},38,-0.8)
plane(slate,{{509,493},{563,451},{627,447},{656,407},{686,394},{644,453},{570,480}},21,-0.52)
plane(russet,{{645,410},{684,390},{706,355},{831,350},{882,372},{741,371}},26,-0.25)
plane(ink,{{676,624},{752,586},{812,478},{915,430},{999,396},{1000,644},{563,644}},45,-0.42)
for i=1,58 do
    local x=rand(740,1050)
    local y=rand(420,685)
    dash(({deep,ink,blue,slate,russet})[math.random(5)],18,x,y,-rand(20,80),rand(9,54))
end
wait(8*24*60)
dash(slate,26,624,521,206,-66)
dash(russet,21,768,441,157,-52)
dash(rose,12,772,438,75,-26)
dash(lavender,12,802,590,104,-43)
dash(russet,23,700,600,71,-53)
dash(apricot,13,565,454,64,-10)
dash(rose,14,646,410,86,-43)
dash(amber,7,689,370,87,-13)
for i=1,24 do
    dash(i%3==0 and foam or jade,5,rand(437,616),rand(518,562),rand(31,97),rand(-9,0))
end
dash(cream,5,449,519,91,-5)
dash(foam,12,461,595,135,-26)

--@ chunk 6
-- Whitewashed tower, roof, lantern and rail. The sun hits only one wall.
wait(9*24*60)
plane(cream,{{701,357},{730,176},{793,176},{817,357}},29,1.61)
plane(slate,{{760,180},{791,176},{817,354},{760,358}},18,1.5)
mark(foam,9,{{773,201},{780,330}})
plane(signal,{{713,268},{721,229},{799,229},{805,268}},17,0)
plane(russet,{{761,229},{799,229},{804,268},{761,268}},12,0)
wait(8*24*60)
dash(ink,10,716,182,92,-1)
dash(ink,5,728,189,67,-1)
plane(ink,{{733,177},{734,132},{788,132},{789,179}},16,1.5)
wait(8*24*60)
dash(amber,24,743,158,37,0)
dash(cream,12,742,153,18,0)
dash(deep,5,766,134,1,43)
plane(signal,{{719,135},{759,101},{803,135}},13,0.05)
dash(ink,7,717,136,87,0)
dash(ink,4,760,78,0,29)
dash(cream,5,730,127,28,-21)
dash(ink,7,745,202,0,14)
dash(ink,8,741,284,0,14)
dash(ink,15,737,320,0,34)
dash(ink,2,710,162,102,0)
for x=711,814,20 do dash(ink,2,x,160,1,21) end
dash(cream,5,708,332,18,-135)
local gull=brush{kind="round",point=1,width=8}
for _,v in ipairs({{142,166,1},{221,154,0.61},{474,252,0.68}}) do
    local x,y,z=table.unpack(v)
    gull:reload(deep,1)
    gull:gesture({{x-30*z,y-9*z,0.02},{x-17*z,y-8*z,0.78},{x,y,0.56},
                  {x+11*z,y-11*z,0.86},{x+25*z,y-15*z,0.01}})
end
--@ chunk 7
-- Dry highlights, a few joints in the stone, the glint from the lantern.
wait(22*24*60)
local hair = {}
local function line(p,w,x,y,d,h)
    local b=hair[w]
    if not b then
        b=brush{kind="round",point=0.8,width=w,stiffness=0.8,lay=3.5,bristles=30}
        hair[w]=b
    end
    b:reload(p,0.94)
    b:stroke({{x,y},{x+d,y+h}},{pressure={0.88,0.58},ramps={0.06,0.18}})
end
for _,s in ipairs({
    {russet,11,498,511,63,-34},{apricot,6,481,510,76,-35},
    {amber,4,545,467,70,-21},{rose,6,589,462,51,-4},
    {jade,8,618,504,35,-39},{slate,7,638,480,62,-31},
    {russet,10,672,460,104,-85},{cream,3,697,369,49,-11},
    {lavender,7,791,464,86,-35},{russet,9,906,419,97,-36},
    {amber,4,898,385,52,-9},{jade,9,857,482,82,-28},
    {slate,9,512,604,143,-52},{rose,5,454,620,93,-20},
    {slate,14,547,637,143,-36},{russet,8,607,567,76,-27},
    {apricot,4,685,615,49,-37},{jade,8,752,605,127,-38},
    {slate,9,888,553,135,-83},{amber,4,784,441,41,-27},
    {foam,4,371,594,152,-12},{cream,3,469,520,89,-3},
    {cream,2,420,519,68,-4},{apricot,3,554,538,52,-9},
    {cream,3,406,357,166,-3},{rose,3,147,359,101,-1}
}) do line(table.unpack(s)) end
for i=1,90 do
    local y=rand(360,623)
    local w=(y-350)/290
    local x=339+randn(0,19+68*w)
    line(i%4==0 and amber or cream, i%2+2,x-22,y,rand(11,55),rand(-2,1))
end
for i=1,26 do
    local x=rand(5,988)
    local y=rand(366,x<400 and 646 or 418)
    line(i%3==0 and lavender or jade,3,x,y,rand(11,91),-rand(1,5))
end
line(cream,5,708,351,12,-79)
line(apricot,3,722,264,5,-33)
line(cream,4,727,224,4,-27)
line(rose,3,746,266,55,-1)
line(cream,4,719,183,93,-1)
line(apricot,3,712,161,59,-1)
line(amber,13,740,149,37,0)
line(cream,10,741,147,16,-1)
line(cream,3,740,143,0,29)
line(rose,3,778,144,1,23)
line(amber,4,716,137,54,-2)
line(cream,3,726,127,34,-22)
line(amber,3,756,84,5,-4)
print("Breakwater",W,H)
