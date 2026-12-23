-- numbers, strings, operators
print(1, 1.0, -0.0, 0.1, 1e15, 1e16, 123456789012345678, 2^53, 2^63, 1e100, 1/0, -1/0, 0/0 ~= 0/0)
print(3 // 2, 3.0 // 2, -3 // 2, 3 // -2, -3 % 2, 3 % -2, -3.5 % 2, 3.5 % -2, 5 % math.huge, -5 % math.huge)
print(7 / 2, 2^0.5, 2^2, 10 // 0.0, -10 // 0.0, 0.0 / 0.0 ~= 0.0 / 0.0)
print(1 << 63, 1 << 64, 1 << -1, -1 >> 1, -1 >> 63, 3 & 5, 3 | 5, 3 ~ 5, ~0, 2.0 | 1)
print("10" + 5, "0x10" * 2, "1e1" + 0, 10 .. 20, 1.5 .. "x", -"2", "3" ^ 2)
print(math.maxinteger + 1 == math.mininteger, math.maxinteger * 2, math.mininteger // -1, math.mininteger % -1)
print(1 == 1.0, "1" == 1, 1 < 1.5, 2^53 == 2^53 + 1, math.maxinteger + 0.0 == math.maxinteger, math.maxinteger < math.maxinteger + 0.0)
print("a" < "b", "a" < "B", "" < "a", "a\0b" < "a\0c", "Z" < "a", "abc" < "abd", "ab" < "abc")
print(not nil, not 0, nil and 1, false or "x", 1 and 2, nil or false, false and nil)
print(#"abc", #"", #{1, 2, 3}, #{n = 1}, #{1, nil, 3}, #{nil, nil, 3}, #{nil}, #{1, 2, nil})
print(0x10, 0xff, 0xA.8p0, 0x.1p4, 0xffffffffffffffff, 0x1p-2, 1e-3, .5, 5., 3e0)
print("\65\066\x41\u{48}\u{20AC}\z
      end", 'a\
b', "tab\tq\"q'", '\'', [[
long
string]], [==[a]]b]==])
print(tostring(1e15), tostring(1e14), 1e300 * 1e10, 123.456, 0.1 + 0.2, 1/3, 100.0, 1e2, 12345678.9, 5e-324, 1.7976931348623157e308)
print(tonumber("10"), tonumber(" 0x1p4 "), tonumber("1e1"), tonumber("z", 36), tonumber("ff", 16), tonumber("8", 8), tonumber("  -7  ", 10), tonumber("1 2"), tonumber(""), tonumber("0x"), tonumber("1e"), tonumber("nan"), tonumber("inf"))
print(math.type(1), math.type(1.0), math.type("1"), math.tointeger(3.0), math.tointeger(3.5), math.tointeger("8"), math.tointeger({}))
do local a <const> = 5; local b <const> = "s"; print(a + 1, b .. a) end
local t = {10, 20, 30, x = 1, ["y z"] = 2, [1.0] = "one", [2^53] = "big"}
print(t[1], t[2], t.x, t["y z"], t[2^53], t[1.0], #t)
-- goto, loops
for i = 1, 3 do for j = 1, 3 do if j == 2 then goto continue end io = (io or "") .. i .. j .. " " ::continue:: end end print(io) io = nil
for i = 10, 1, -3 do print("down", i) end
for i = 1.0, 2, 0.25 do print("float", i) end
for i = math.maxinteger - 1, math.maxinteger do print("edge", i) end
for i = 1, 0 do print("never") end
for i = 3, 1 do print("never") end
for i = 1, 2.9 do print("flimit", i) end
for i = 1, math.huge do if i > 3 then break end print("huge", i) end
for i = -1, -math.huge, -1 do if i < -3 then break end print("nhuge", i) end
do local i = 1 while i < 4 do i = i + 1 if i == 3 then break end end print("while", i) end
do local n = 0 repeat local k = n n = n + 1 until k >= 3 print("repeat", n) end
do local k = 0 ::top:: k = k + 1 if k < 5 then goto top end print("goto", k) end
-- closures in loops
local fs = {} for i = 1, 3 do fs[i] = function() i2 = (i2 or 0) + i return i, i2 end end print(fs[1](), fs[2](), fs[3]())
local function counter() local n = 0 return function() n = n + 1 return n end, function() return n end end
local inc, get = counter() inc() inc() print(get(), inc(), get())
-- varargs
local function va(...) local a, b = ... return select("#", ...), a, b, ... end
print(va()) print(va(1)) print(va(1, nil, 3, nil)) print((va(1, 2, 3)))
local function pk(...) local t = {...} return #t, t[1], ... end print(pk(5, 6, 7))
local function named(a, ...t) return a, t.n, t[1], t[2], #t end print(named(1, 2, 3)) print(named(1))
local function named2(...t) t[1] = "changed" return ... end print(named2(1, 2))
local function named3(...t) return t.n, t[2], t.x end print(named3(7, 8, 9))
print(select(-1, 1, 2, 3), select(2, "a", "b", "c")) print(select("#")) print(select("#", nil, nil))
-- multiple assignment
local a, b, c = 1, 2 print(a, b, c) a, b = b, a print(a, b)
local q = {1, 2} local i = 1 i, q[i] = i + 1, 20 print(i, q[1], q[2])
do local a = {} local b = a a.x, a = 1, {} print(b.x, a.x) end
print((function() return 1, 2, 3 end)()) print(((function() return 1, 2, 3 end)()))
print(#{(function() return 1, 2, 3 end)()}, #{(function() return 1, 2, 3 end)(), 10})
print(2^3^2, -2^2, not 1 == 2, 1 .. 2 .. 3, 2 * 3 + 4 * 5 - 6 / 2, (2 + 3) * 4, 7 - 3 - 2, 1 + 2 < 4 and "y" or "n")
print(5 // 0.3, 5.3 % 0.7, -7 // 2.0, 1e308 * 10 == math.huge, 3 | 4 ~ 1 & 7 << 2)
local s = "" for k, v in ipairs({1, 2, nil, 4}) do s = s .. k .. "=" .. v .. ";" end print(s)
print(type(print), type(nil), type({}), type("x"), type(2), type(true), type(function() end))
print(_VERSION, _G._G == _G, _ENV == _G)
do local _ENV = {print = print, x = 5} print(x) y = 6 print(y) end print(y)
local function f(...) return ... end print(f(1, nil), (f(1, 2))) print(f())
print(rawequal("a", "a"), rawequal({}, {}), rawlen({1, 2}), rawlen("abc"), rawget({5}, 1), rawset({}, 1, 2)[1])
print(next({})) print(next({5})) print(type(next)) print(1e15 // 1, 2^31 | 0, "abc" .. 1.0)
do global print global g1 = 5 print(g1) end print(g1)
