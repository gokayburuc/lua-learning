-- Store a built-in function in a table field
local a = {p = print}
a.p("Hello World") --> Hello World

-- Assign functions as table fields (modules/objects)
local Lib = {
  foo = function (x, y) return x + y end,
  goo = function (x, y) return x - y end
}

print(Lib.foo(10, 4)) --> 14
print(Lib.goo(10, 4)) --> 6


-- Alternative Writing 
local NewLib = {}

function NewLib.foo(x, y)
  return x + y
end

function NewLib.goo(x, y)
  return x - y
end



-- Returning Functions from Functions (Function Factories)

-- A function factory that returns a derivative approximation function
local function derivative (f, delta)
  delta = delta or 1e-4
  return function (x)
    return (f(x + delta) - f(x)) / delta
  end
end

derivative(1,4)


-- Using Closures and Upvalues
local function newCounter ()
  local count = 0
  return function () -- Anonymous closure accessing 'count' [10]
    count = count + 1
    return count
  end
end

local c1 = newCounter()
print(c1()) --> 1 [10]
print(c1()) --> 2 [10]


-- Function Redefinition and Sandboxing
do
  local oldSin = math.sin
  local k = math.pi / 180
  math.sin = function (x)
    return oldSin(x * k) -- Redefine math.sin to accept degrees instead of radians [13]
  end
end