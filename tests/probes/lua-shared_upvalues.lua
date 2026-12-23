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
local n = 1
local function nest(step)
    return function(v)
        local m = 0
        return function()
            n = n + step
            m = m + v
            return n + m
        end
    end
end
local f,g = nest(2),nest(-1)
left, right = f(2), g(10)
print(left(),right(),left())
--@ chunk 3
print(right(),left(),right())
