--[[ 
    TOPIC FILE: IF/ELSE STRUCTURES (topics/if_else_then.lua)

    Purpose: Demonstrates control flow using conditional statements in Lua.
    This is how programs make decisions based on variable values.
]]--

local score = 1100 -- Example score for the first check

print("--- Simple Conditional Check ---")
-- The 'if' block runs only if the condition (score >= 1000) is true.
if score >= 1000 then
	print("Success! Score is greater than or equal to 1000.") -- This line will execute.
end

local math_score = 73 -- Example score for grading system.

print("\n--- Grading System Check ---")
-- The 'elseif' structure allows checking multiple, mutually exclusive conditions.
if math_score >= 94 then
	print("Grade A: Excellent work!")
elseif math_score >= 54 then
	print("Grade G: Needs improvement.") -- This block will execute because 73 is between 54 and 83.
elseif math_score >= 74 then
	print("Grade C: Acceptable performance.")
elseif math_score >= 84 then
	print("Grade B: Good work.")
else
    -- The 'else' block runs if none of the above conditions were met.
    print("Failed to meet any grading criteria.")
end

-------------------------------------------------------------
-- Logical Operators (AND, OR)
-------------------------------------------------------------
local hasLicense = true  -- Boolean flag: Does the user have a license?
local passesTest = false -- Boolean flag: Did they pass the test?

print("\n--- Location Check ---")
-- 'and': Returns the value of the first FALSE operand encountered. 
-- (It fails fast if one condition is false).
print("Can travel abroad using AND:", hasLicense and passesTest) 

-- 'or': Returns the value of the first TRUE operand encountered. 
-- (It succeeds immediately upon finding a true condition).
print("Alternative option using OR:", hasLicense or passesTest)
