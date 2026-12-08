local a = 25
local b = 35
local c = a % b

-- math operations
if c == a - math.floor(a / b) * b then
	print("there is equiality")
else
	print("There is no equality")
end

