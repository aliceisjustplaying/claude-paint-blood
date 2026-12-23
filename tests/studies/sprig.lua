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
-- Olive sprig on tinted paper. One chunk, using only engine 9 drawing tools.
canvas{size=126, aspect=1.45, seed=41,
       paper={grammage=165,tone={{"lead white",9},{"yellow ochre",1},{"raw umber",0.6}}}}
local dark,ink = pencil("4B"),chalk()
local function sprig(x,y,dx,dy,r)
    local len=math.sqrt(dx*dx+dy*dy)
    local nx,ny=-dy/len,dx/len
    local function vein(t,v)
        return {x+dx*t+nx*v*r, y+dy*t+ny*v*r}
    end
    local left,right={},{}
    for i=0,24 do
        local t=i/24
        local w=math.sin(t*math.pi)^0.83
        left[i+1]=vein(t,w*1.18)
        right[25-i]=vein(t,-w*0.82)
    end
    local side=poly(left)
    local leaf=poly(right)+side
    dark:hatch(leaf,{angle=-1.08,spacing=6.1,pressure=0.45,length=33})
    dark:hatch(side,{angle=0.65,spacing=4.3,pressure=0.67,length=38})
    dark:sharpen()
    dark:line(left,{pressure=0.85})
    dark:line(right,{pressure=0.51})
    for i=2,7 do
        local t=i*0.105
        local h=t+0.21
        erase({vein(t,0),vein(h,-0.7*math.sin(math.pi*h))},{width=3,strength=0.78})
        dark:line({vein(t,0),vein(h,0.98*math.sin(math.pi*h))},{pressure={0.58,0.13}})
    end
    erase({vein(0.03,0),vein(0.45,-0.04),vein(0.98,0)},{width=6.5,strength=0.9})
    dark:line({vein(0,0),vein(0.7,0.05),vein(1,0)},{pressure={0.85,0.49,0.05}})
end
dark:sketch({{121,614},{305,473},{485,329},{670,222},{730,198}},
            {pressure=0.64,passes=5,wander=3})
sprig(271,501,-58,-252,36)
sprig(290,485,281,40,41)
sprig(404,392,2,-268,43)
sprig(465,345,253,30,39)
sprig(572,271,43,-189,29)
sprig(653,232,209,32,27)
sprig(713,207,172,-114,24)
for _,v in ipairs({{349,341,368,419},{298,359,367,418},{519,252,535,299},{540,435,494,359},{686,160,666,228}}) do
    local x,y,a,b=table.unpack(v)
    dark:sketch({{a,b},{x,y}},{pressure=0.61,passes=2,wander=1.5})
    local fruit=ellipse(x,y,24,32)
    ink:hatch(fruit,{angle=-1.18,spacing=4,pressure=0.8,length=19})
    dark:hatch(fruit,{angle=0.55,spacing=2.7,pressure=0.8,length=26})
    erase(ellipse(x-7,y-14,5,8),{strength=0.95})
    dark:line({{x+18,y+11},{x+12,y+24},{x,y+30},{x-12,y+25}},
              {pressure={0.4,0.8,0.83,0.4}})
end

