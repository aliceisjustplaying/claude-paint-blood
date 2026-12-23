-- the system's math functions, bit for bit
math.randomseed(5) local r = math.random local bad = {}
local function x() local k = r(5) if k == 1 then return r() elseif k == 2 then return r() * 20 - 10 elseif k == 3 then return r(-100000, 100000) / 1000 elseif k == 4 then return r() * 10^r(-8, 8) else return r(-50, 50) * 1.0 end end
for _, f in ipairs{"sin", "cos", "tan", "exp", "log", "asin", "acos", "atan", "sqrt"} do for i = 1, 6000 do local v = x() if f == "asin" or f == "acos" then v = r() * 2 - 1 end if f == "log" then v = math.abs(v) end print(f, string.format("%a %a", v, math[f](v))) end end
for i = 1, 6000 do local a, b = x(), x() print("atan2", string.format("%a %a %a", a, b, math.atan(a, b))) print("pow", string.format("%a %a %a", a, b, math.abs(a) ^ b)) print("log2", string.format("%a %a %a", a, math.log(math.abs(a), 2), math.log(math.abs(a), 10))) print("fmod", string.format("%a %a %a", a, b, math.fmod(a, b))) end
