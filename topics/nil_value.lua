--[[ 
    TOPIC FILE: NIL VALUE & TYPES (topics/nil_value.lua)

    Purpose: Demonstrates the 'nil' value in Lua, which represents the absence of any value.
    Understanding nil is crucial for writing robust code that handles missing data gracefully.
]]--

local last_name = nil -- Initializing a variable to nil explicitly signals it has no value yet.
local first_name = "Gokay" 
local age = 38        -- These variables have definite values (string, number).

-- Concatenation demo: Joining strings and variables together using '..'.
local full_name = first_name .. "Buruc" .. "Age:" .. age
print("--- Name Construction ---")
print(full_name)


-------------------------------------------------------------
-- Demonstrating the value of 'nil'
-------------------------------------------------------------
print("\n[Nil Value Check]: ")

-- When we print a variable that has not been assigned a value, Lua prints nil.
local uninitializedVariable = nil
print("Value of uninitializedVariable:", uninitializedVariable) 

-- A common pattern is to check if something is nil before using it:
if last_name == nil then
    print("The last name variable currently holds no value (is nil).")
else
    print("Last Name found:", last_name)
end
