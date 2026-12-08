local inventory = {
	slot1 = "Sword", -- Key is a string.
	slot2 = "Potion",
	slot3 = "Map",
}

-- Iterates over ALL key/value pairs, regardless of whether the key is numeric or symbolic.
for key, item in pairs(inventory) do
	print("Key:", key, "contains:", item)
end

-- This attempts to access items by explicit numerical index (1, 2, 3...).
for i = 1, 3 do
	local key_str = "slot" .. i -- Reconstructing the expected key name for print output.
	print(key_str .. " contains: " .. inventory["slot" .. i])
end
