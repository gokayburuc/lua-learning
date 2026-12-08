-- Return Multiple Values
local function getPlayerPosition()
	return 100, 200 -- Returns X coordinate and Y coordinate.
end

local x, y = getPlayerPosition()
print("Current Player Position:", "x=", x, ", y=", y)
