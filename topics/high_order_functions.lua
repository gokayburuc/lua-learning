-- High Order Functions

local network = {
  {name = "grauna", IP = "210.26.30.34"},
  {name = "lua", IP = "210.26.23.12"}
}

local another_network = {
  {name = "grauna", IP = "210.25.30.34"},
  {name = "lua", IP = "210.25.23.12"}
}

-- Pass an inline anonymous function as an order comparator
table.sort(network, function (a, b)
  return a.name > b.name
end)

-- Burada bir fonksiyon içerisinde başka bir fonksiyon çalıştırıyoruz.

