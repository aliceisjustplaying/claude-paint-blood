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
local shared = 3
function bump(x)
    shared = shared + x
    return shared, shared * 2
end
local function collect(...)
    return {...}
end
state = collect(bump(4))
alias = state
print("first", #state, table.unpack(state))
local order = {}
for k,v in pairs({d=3,b=1,c=2}) do
    order[#order+1] = k .. v
end
print(table.concat(order, ","))
print(math.random(1, 10), math.random(-50, 75), math.random(100))
print(string.format("%.2f", 7/8), 19//4, -9%5)
local terms = {}
for s in ("15 7 32"):gmatch("%d+") do
    table.insert(terms, tonumber(s))
end
table.sort(terms, function(a,b) return a < b end)
print(terms[1], terms[#terms])

--@ chunk 3
local n = 0
for i=1,6 do
    if i%2 == 0 then goto skip end
    n = n + i
    ::skip::
end
local a, b = bump(n)
alias[1] = b
print("shared", a, state[1], shared)
print("globals", type(bump), _G.alias == state)
