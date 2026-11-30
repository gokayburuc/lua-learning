--[[ 
    TOPIC FILE: VARIABLES (topics/variables.lua)

    Purpose: Demonstrates variable declaration and scope management in Lua.
    Crucially, this section teaches the difference between 'local' and global variables,
    which is vital for writing clean, predictable code.
]]--

-- Local variables are preferred! They ensure that the variable only exists 
-- within the function or block where it was declared. This prevents naming collisions.
local name = "Gokay"        -- Declaring a local string variable.
local surname = "Buruc"     -- Another local string.
local age = 39              -- Local number type for storing years.
local licence = true        -- Boolean value (true/false).

print("--- Basic Variable Demo ---")
print("Name: ", name, ", Surname: ", surname, ", Age: ", age)


-------------------------------------------------------------
-- Demonstrating simple arithmetic and state change:
-------------------------------------------------------------
local coins = 10           -- Initialize a local counter.
coins = coins + 5           -- Incrementing the value. (Lua supports direct math operations).

print("\n[Coin Counter]: Starting at 10, increased by 5 to:", coins)


local health = 80          -- Initial resource level.
health = health - 25       -- Decreasing the resource level.

print("[Health Tracker]: Starting at 80, reduced by 25 to:", health)

-- If we were to remove the 'local' keyword from name, it would become a global variable, 
-- potentially impacting other parts of our program unexpectedly!
