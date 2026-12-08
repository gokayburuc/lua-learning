local last_name = nil -- Initializing a variable to nil explicitly signals it has no value yet.
local first_name = "Gokay"
local age = 38 -- These variables have definite values (string, number).

-- Concatenation demo: Joining strings and variables together using '..'.
local full_name = first_name .. "Buruc" .. "Age:" .. age
print("--- Name Construction ---")
print(full_name)

-------------------------------------------------------------
-- Demonstrating the value of 'nil'
-------------------------------------------------------------
print("======== " .. "Nill Value Checking" .. "============")

-- When we print a variable that has not been assigned a value, Lua prints nil.
local uninitializedVariable = nil
print("Value of uninitializedVariable:", uninitializedVariable)

-- A common pattern is to check if something is nil before using it:
if last_name == nil then
	print("The last name variable currently holds no value (is nil).")
else
	print("Last Name found:", last_name)
end
