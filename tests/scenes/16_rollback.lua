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
local amount = 4
function add(x)
    amount = amount + x
    return amount
end
memo = {count=1, inner={"old"}}
again = memo.inner
blue = pile{{"cobalt blue", 1}, name="blue"}
b = brush("flat", 90)
b:load(blue, 1)
print("setup", add(1))

--@ chunk 3
add(99)
again[1] = "changed"
memo.count = 37
memo.inner = {}
new_name = "leaked"
b:stroke({{90, 120}, {900,120}}, {pressure=1})
b:wipe(1)
wait(60*8)
math.random(10000)
print("discard me")
error("intentional rollback")

--@ chunk 4
print("after", add(1), memo.count, memo.inner[1], again == memo.inner, new_name)
print(wait(0), math.random(10000))
b:stroke({{135, 430}, {850,430}}, {pressure=0.94})
print("commit")
