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
local count, errors, digest = 0, 0, 17
local function add(s)
    for i = 1, #s do
        digest = (digest * 257 + string.byte(s, i)) % 2147483647
    end
    digest = (digest * 257 + 256) % 2147483647
end
local function record(ok, ...)
    count = count + 1
    if not ok then
        errors = errors + 1
        add("error")
        return
    end
    local n = select("#", ...)
    add(tostring(n))
    for i = 1, n do
        local v = select(i, ...)
        local kind = type(v)
        add(kind)
        if kind == "number" then add(math.type(v)) end
        if kind ~= "table" and kind ~= "function" then
            add(v ~= v and "nan" or tostring(v))
        end
    end
end
local function probe(f) record(pcall(f)) end
probe(function() return - (-9223372036854775808) end)
probe(function() return - ((-9223372036854775807-1)) end)
probe(function() return - (-9007199254740993) end)
probe(function() return - (-7) end)
probe(function() return - (-0.0) end)
probe(function() return - (-2.7) end)
probe(function() return - (0) end)
probe(function() return - (0.00001) end)
probe(function() return - (1) end)
probe(function() return - (3.14159) end)
probe(function() return - (9007199254740992) end)
probe(function() return - (9223372036854775807) end)
probe(function() return - (9223372036854775808.0) end)
probe(function() return - ((1/0)) end)
probe(function() return - ((-1/0)) end)
probe(function() return - ((0/0)) end)
probe(function() return - ('9') end)
probe(function() return - ('13.5') end)
probe(function() return - (true) end)
probe(function() return - (nil) end)
probe(function() return - ({}) end)
probe(function() return # (-9223372036854775808) end)
probe(function() return # ((-9223372036854775807-1)) end)
probe(function() return # (-9007199254740993) end)
probe(function() return # (-7) end)
probe(function() return # (-0.0) end)
probe(function() return # (-2.7) end)
probe(function() return # (0) end)
probe(function() return # (0.00001) end)
probe(function() return # (1) end)
probe(function() return # (3.14159) end)
probe(function() return # (9007199254740992) end)
probe(function() return # (9223372036854775807) end)
probe(function() return # (9223372036854775808.0) end)
probe(function() return # ((1/0)) end)
probe(function() return # ((-1/0)) end)
probe(function() return # ((0/0)) end)
probe(function() return # ('9') end)
probe(function() return # ('13.5') end)
probe(function() return # (true) end)
probe(function() return # (nil) end)
probe(function() return # ({}) end)
probe(function() return not (-9223372036854775808) end)
probe(function() return not ((-9223372036854775807-1)) end)
probe(function() return not (-9007199254740993) end)
probe(function() return not (-7) end)
probe(function() return not (-0.0) end)
probe(function() return not (-2.7) end)
probe(function() return not (0) end)
probe(function() return not (0.00001) end)
probe(function() return not (1) end)
probe(function() return not (3.14159) end)
probe(function() return not (9007199254740992) end)
probe(function() return not (9223372036854775807) end)
probe(function() return not (9223372036854775808.0) end)
probe(function() return not ((1/0)) end)
probe(function() return not ((-1/0)) end)
probe(function() return not ((0/0)) end)
probe(function() return not ('9') end)
probe(function() return not ('13.5') end)
probe(function() return not (true) end)
probe(function() return not (nil) end)
probe(function() return not ({}) end)
probe(function() return ~ (-9223372036854775808) end)
probe(function() return ~ ((-9223372036854775807-1)) end)
probe(function() return ~ (-9007199254740993) end)
probe(function() return ~ (-7) end)
probe(function() return ~ (-0.0) end)
probe(function() return ~ (-2.7) end)
probe(function() return ~ (0) end)
probe(function() return ~ (0.00001) end)
probe(function() return ~ (1) end)
probe(function() return ~ (3.14159) end)
probe(function() return ~ (9007199254740992) end)
probe(function() return ~ (9223372036854775807) end)
probe(function() return ~ (9223372036854775808.0) end)
probe(function() return ~ ((1/0)) end)
probe(function() return ~ ((-1/0)) end)
probe(function() return ~ ((0/0)) end)
probe(function() return ~ ('9') end)
probe(function() return ~ ('13.5') end)
probe(function() return ~ (true) end)
probe(function() return ~ (nil) end)
probe(function() return ~ ({}) end)
print(count, errors, digest)
