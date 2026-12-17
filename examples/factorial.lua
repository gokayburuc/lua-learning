-- defines a factorial function
local function fact(n)
	if n == 0 then
		return 1
	else
		return n * fact(n - 1)
	end
end

print("enter a number:")
local a = io.read("*number") -- read a number
print(fact(a))

local function Factorial(n)
	if n == 0 then
		return 1
	else
		return n * Factorial(n - 1)
	end
end

local function test_function()
	local a = io.read("*numbber")
end

print(Factorial(a))
