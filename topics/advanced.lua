-- Return Multiple Values
local function getPlayerPosition()
	return 100, 200 -- Returns X coordinate and Y coordinate.
end

local x, y = getPlayerPosition()
print("Current Player Position:", "x=", x, ", y=", y)

-------------------------------------------------------------
-- Data Type Conversions & Arithmetic Quirks
-------------------------------------------------------------
local function getEnemyPowers()
	return 1, 2, 3, 4, 5 -- Demonstrating multiple returns again.
end

local a, b, c, d, e = getEnemyPowers()
print("\n[Power Stats]:", "a=" .. a, ", b=" .. b, "c=" .. c, "d=" .. d, "e=" .. e)

-------------------------------------------------------------
-- Table Iteration Methods (Crucial for understanding Lua data structures)
-------------------------------------------------------------

local inventory = {
	slot1 = "Sword", -- Key is a string.
	slot2 = "Potion",
	slot3 = "Map",
}

-- Iterates over ALL key/value pairs, regardless of whether the key is numeric or symbolic.
for key, item in pairs(inventory) do
	print("Key:", key, "contains:", item)
end

-- This attempts to access items by explicit numerical index (1, 2, 3...).
for i = 1, 3 do
	local key_str = "slot" .. i -- Reconstructing the expected key name for print output.
	print(key_str .. " contains: " .. inventory["slot" .. i])
end
