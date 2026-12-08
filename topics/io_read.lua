io.write("What is your name?")

-- gets data from the user
local first_name = io.read()

print("Thanks for joining us, " .. first_name .. "!")

io.write("What is your age?")
local age = tonumber(io.read())

print("Next year you'll be" .. age + 1)
