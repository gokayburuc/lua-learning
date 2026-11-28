-- multiple return values

local function getPlayerPosition()
	return 100, 200
end

local x, y = getPlayerPosition()
print("Player Position: ", "x=" .. x, "y=" .. y)

local function getEnemyPowers()
	return 1, 2, 3, 4, 5
end

local a, b, c, d, e = getEnemyPowers()
print("Enemy powers:", "a=" .. a, "b=" .. b, "c=" .. c, "d=" .. d, "e=" .. e)

-- Anonymous Functions
local boost = function(x)
	return x * 1.5
end

print("Boosted Damage:", boost(20))
print("Boosted Damage:", boost("20"))

-- WARN: Lua is dynamic language
print("10" * 5)
-- print("10"*"foobar") -- WARN: this will give error :  attempt to perform arithmetic on a string value

print("Converted number", tonumber("500")) -- convert the value

-- Table Iteration
local inventory = {
	slot1 = "Sword",
	slot2 = "Potion",
	slot3 = "Map",
}

-- WARN: lua tables are unordered by default
-- lua tables are hash tables
for key, item in pairs(inventory) do
	print(key .. " contains:" .. item)
end

-- ordered list using concat and range
for i = 1, 3 do
	local key = "slot" .. i
	print(key .. "contains: " .. inventory[key])
end
