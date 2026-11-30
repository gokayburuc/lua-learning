--[[ 
    TOPIC FILE: METATABLES (topics/meta_tables.lua)

    Purpose: Demonstrates how Metatables allow developers to overload Lua's built-in operators 
    and modify the behavior of tables. This is one of the most powerful and advanced topics in Lua.
]]--

print("--- Metatable Demonstration ---")

-------------------------------------------------------------
-- 1. __index: Miras Alma (Inheritance) Simülasyonu
-------------------------------------------------------------
-- Amacı: Bir anahtar bulunamadığında, Lua'nın nereye bakacağını belirtmek.
local animal = { name = "Lion", sound = "Roar" } -- Temel nesne

local animal_class = {} -- Sınıf/prototip yapısı
animal_class.__index = animal_class 

-- Bir metatable oluşturarak, 'animal' tablosuna bir meta-tablo atıyoruz.
-- Bu sayede Lua, 'animal'da bulunamayan anahtarlar için öncelikle bu tabloya bakar.
local meta_meta = {
    __index = { breed = "Lion", canRoar = true } -- Eğer 'name' bulunamazsa buraya bakılır.
}

setmetatable(animal, meta_meta) 

print("\n[1. __index Demo - Miras Alma]")
-- Bu kod çalışırken, Lua önce 'animal' içinde arar (bulur), ama eğer başka bir anahtar sorsak...
-- Varsayalım ki biz 'diet' bilgisini eklemedik ama onu sorguluyoruz:
print("Lion'ın türü:", animal.breed) -- __index sayesinde bu değer bulunuyor!


-------------------------------------------------------------
-- 2. __call: Tabloyu Fonksiyon Gibi Davran Düzey (Callable Table)
-------------------------------------------------------------
local function make_callable()
	local callable_table = {}
    
    -- Bu metatable, 'callable_table' tablosu bir fonksiyon gibi çağrıldığında devreye girer.
	callable_table.__call = function(...) 
		print("--- CALLABLE TABLE TESPİT EDİLDİ ---")
        local count = table.getn(select(...)) -- Geçilen argüman sayısını buluruz.
		print("Bu tablo, fonksiyon gibi çağrıldı ve", count, "parametre aldı.")
	end

    return callable_table
end

local function_instance = make_callable()

-- Çağırma işlemi: Parantez () ile çağırdığımız an __call metodu çalışır.
print("\n[2. __call Demo]")
function_instance(10, "Merhaba") -- Bu çağrı nedeniyle __call tetiklenir.


-------------------------------------------------------------
-- 3. __newindex: Yeni Anahtar Atamasını Yakalama (Intercepting Assignments)
-------------------------------------------------------------
local userData = {}

-- Amacı: Kullanıcı 'userData.yeni_anahtar' şeklinde bir atama yaptığında, 
-- bu işlemi yakalayıp özel bir iş yapmamızı sağlar.
userData.__newindex = function(t, key, value) 
	print("\n[3. __newindex Demo]")
    print("!!! YAPILANDIRICI TESPİT EDİLDİ !!!")
    print("Bir anahtar atanmaya çalışıldı: '", key, "' değeri:", value)
    -- Atamayı yapmadan önce ek bir kontrol veya işlem yapılabilir.
	t[key] = value -- Aslında atama burada yine yapılıyor.
end

-- Bu satır çalıştığında, __newindex metodu devreye girer ve ne olduğunu bildirir.
userData.city = "Istanbul" 

print("\n--- Devreçık Demo Bitti ---")<|"|>,path:<|"|>topics/meta_tables.lua<|"|>}<tool_call|>
