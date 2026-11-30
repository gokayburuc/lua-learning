-- Anonymous Functions (Lambdas)

-- These functions are created on the fly and are often passed as arguments.

local boost = function(x) -- Defines an anonymous function that accepts 'x'.
	return x * 1.5 -- The return value is calculated based on input.
end

print("Boosted Damage (Number):", boost(20))
print("Boosted Damage (String Coerced):", boost("20"))

