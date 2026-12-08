local gameTitle = "Super Pixel Quest"

local upperCaseTitle = string.upper(gameTitle)
print("Uppercase Title:", upperCaseTitle) -- Converts all characters to capital letters.

local partOne = string.sub(gameTitle, 1, 5)
print("First 5 characters:", partOne)

local partTwo = string.sub(gameTitle, 1, 10)
print("First 10 characters:", partTwo)

local titleLength = string.len(gameTitle)
print("Total Length:", titleLength)

local foundItem = "Golden Sword"
print("\n[Inventory]: You successfully found a " .. foundItem .. "!")

print("Level Completed:", "Dooms Cry")
