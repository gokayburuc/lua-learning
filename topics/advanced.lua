-- Multiple Return Functions
local function getEnemyPowers()
	return 1, 2, 3, 4, 5
end

-- assignment to multiple values
local a, b, c, d, e = getEnemyPowers()

print("[Power Stats]:", "a=" .. a, ", b=" .. b, "c=" .. c, "d=" .. d, "e=" .. e)
