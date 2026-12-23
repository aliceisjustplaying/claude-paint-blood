math.randomseed(99) local r = math.random
-- borders of tables with holes, however they grew
for round = 1, 3000 do
  local t = ({function() return {} end, function() return {1, 2, 3} end, function() return {1, nil, 3} end, function() return {nil, nil, 3, 4} end, function() return {1, 2, 3, 4, 5, 6, 7, 8, x = 1} end, function() return table.pack(1, 2, nil, 4) end, function() return table.create(r(0, 9), r(0, 5)) end})[r(7)]()
  local out = {#t}
  for step = 1, r(1, 40) do
    local k = r(6)
    if k <= 3 then t[r(1, 20)] = step elseif k == 4 then t[r(1, 20)] = nil elseif k == 5 then t[#t + 1] = step else local s = ({"a", "b", "cc", "ddd", "x", "y", "zz", 1.5, -1, 0, true, false, 100, 1000})[r(14)] t[s] = r(3) > 1 and step or nil end
    if r(2) == 1 then out[#out + 1] = #t end
  end
  out[#out + 1] = #t out[#out + 1] = rawlen(t) for k, v in pairs(t) do out[#out + 1] = tostring(k) .. "=" .. tostring(v) end print(round, table.concat(out, " "))
end
-- sorting with all kinds of orders
local orders = {function(a, b) return a < b end, function(a, b) return a > b end, function(a, b) return a % 10 < b % 10 end, function(a, b) return a <= b end, function(a, b) return true end, function(a, b) return false end, function(a, b) return r(2) == 1 end, function(a, b) return a // 100 < b // 100 end}
for round = 1, 600 do local t = {} local n = r(0, r(2) == 1 and 12 or 400) for i = 1, n do t[i] = r(1, r(2) == 1 and 20 or 1000) end if r(3) == 1 then local c = n for i = 1, n do t[i] = i % (r(4) == 1 and 3 or c + 1) end end local o = r(0, #orders) print(round, o, pcall(table.sort, t, orders[o])) print(table.concat(t, " ")) end
for round = 1, 60 do local t = {} for i = 1, r(1, 60) do t[i] = ({"b", "a", "B", "aa", "ab", "", "a\0", "\200", "z"})[r(9)] .. r(1, 5) end table.sort(t) print(table.concat(t, " ")) end
do local t = {} for i = 1, 2000 do t[i] = i % 2 == 0 and i or 5000 - i end table.sort(t, function(a, b) return a // 50 < b // 50 end) print(table.concat(t, " ")) end
-- churn that must survive collections
local keep = {} for i = 1, 60000 do local s = "k" .. (i % 5000) keep[s] = {i, s, function() return i end} if i % 3 == 0 then keep["k" .. r(0, 4999)] = nil end end local n, sum = 0, 0 for k, x in pairs(keep) do n = n + 1 sum = sum + x[1] + x[3]() assert(x[2] == k) end print(n, sum)
do local parts = {} for i = 1, 20000 do parts[#parts + 1] = ("%d,"):format(i) if #parts > 100 then parts = {table.concat(parts)} end end print(#table.concat(parts)) end
do local s = "" for i = 1, 3000 do s = s .. i end print(#s, s:sub(-20)) end local q = {} for i = 1, 200000 do q = {q, i} if i % 1000 == 0 then q = {} end end print(q[1])
