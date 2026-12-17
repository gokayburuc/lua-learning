-- Function (Modular Game Logic)
local function SayHello(name)
	print("Hello", name)
end

SayHello("Gokay")

local function TakeDamage(playerHealth, damage)
	return playerHealth - damage
end

local function greet(name)
	print("Welcome to the arena," .. name .. "!")
end

local health = TakeDamage(100, 20)
print("Player Health after damage:", health)

-- Shadowing
local SayHello = greet
SayHello("Gokay")

-- Args
function Print_stuff(...)
	local args = { ... }
	print("Hello", ...)
	print("Hello" .. args[1])
	print("Hello", args[2])
end

Print_stuff("Trevor", "Joe", "Michael")

local function Print_Personal_Information(...)
	local args = { ... }
	print("Hello" .. args[1] .. " Your age is " .. args[2])
end

Print_Personal_Information("Trevor", 35)
