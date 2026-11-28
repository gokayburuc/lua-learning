local score = 1100

-- if ... then ... end
if score >= 1000 then
	print("Score bigger than 1000")
end

-- if ... then ... elseif ... end
local math_score = 73

if math_score >= 94 then
	print("A")
elseif math_score >= 54 then
	print("Gecerli")
elseif math_score >= 74 then
	print("C")
elseif math_score >= 84 then
	print("B")
end

-- AND , OR
local DriveLicence = true
local ToeflScore = false
print("Abroad Available! ", DriveLicence and ToeflScore)
print("Abroad Maybe? ", DriveLicence or ToeflScore)

