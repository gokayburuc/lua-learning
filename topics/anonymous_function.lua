-- Anonymous Functions (Lambdas)

local boost = function(x)
	return x * 1.5
end

print("Boosted Damage (Number):", boost(20))
print("Boosted Damage (String Coerced):", boost("20"))

