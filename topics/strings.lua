--[[ 
    TOPIC FILE: STRINGS (topics/strings.lua)

    Purpose: Demonstrates various methods for handling, manipulating, and querying string data in Lua.
    String manipulation is fundamental for anything involving text, I/O, or user input.
]]--

local gameTitle = "Super Pixel Quest" 

print("--- String Manipulation Demo ---")

-- Conversion to uppercase using string.upper()
local upperCaseTitle = string.upper(gameTitle)
print("Uppercase Title:", upperCaseTitle) -- Converts all characters to capital letters.

-- Substring Extraction (using string.sub(s, start_index, end_index))
-- This extracts a portion of the string based on 1-based indexing.
local partOne = string.sub(gameTitle, 1, 5) 
print("First 5 characters:", partOne)

-- Extracting a larger segment (e.g., first 10 characters).
local partTwo = string.sub(gameTitle, 1, 10) 
print("First 10 characters:", partTwo)

-- Getting the total length of the string using string.len()
local titleLength = string.len(gameTitle)
print("Total Length:", titleLength)


-------------------------------------------------------------
-- String Concatenation: Joining strings together is done with '..'
-------------------------------------------------------------
local foundItem = "Golden Sword"
print("\n[Inventory]: You successfully found a " .. foundItem .. "!")

-- Simple text combining for output messages.
print("Level Completed:", "Dooms Cry") 
