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

local SayHello = greet
SayHello("Gokay")

-- Global Functions
-- NOTE:  global function stars with capital letters
function Do_Some_Stuff(first_name)
	print("Hello" .. first_name)
end

Do_Some_Stuff("Gokay")

-- use function as parameter
local get_age = function()
	print("Your age is 39")
end

local function personal_info(firstname, age)
	print("Hello", firstname)
	age()
end

personal_info("Gokay", get_age)

--

local function GetAge2()
	print("Your age is 45")
	return function()
		print("Your age was 39, was right?")
	end
end

local function do_another_stuff(firstname, age)
	print("Hello " .. firstname)
	age()
end

do_another_stuff("Gokay", GetAge2())
