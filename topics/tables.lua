-- Array Table (inventory)
local inventory = {
    "sword",
    "sheild",
    "potion",
}


print("First item:", inventory[1]) --array tables start from 1 
print("Second item:", inventory[2])
print("Third item:", inventory[3])


for x = 1, #inventory do 
    print("Item: " .. x .. ":", inventory[x])
end


-- Key - Value Pair Tables 

local enemy = {
    type = "Goblin",
    health = 50,
    damage = 10
}

print("Enemy Type:",enemy.type)
print("Enemy Health:", enemy.health)
print("Enemy Damage:", enemy.damage)
print("Enemy Type(classic):", enemy["type"])