-- Function to compute the Two Sum solution
function twoSum(nums, target)
    --[[Lua Tables as Hash Maps
Dynamic Key-Value Storage:
Lua tables can store key-value pairs where keys can be numbers, strings, 
or even other types (except nil). When used this way, they function 
similarly to hash maps or dictionaries in other languages.

Underlying Implementation:
Internally, Lua implements tables using a hash table mechanism for 
non-integer keys (and an array structure for consecutive integer keys). 
This provides average constant time complexity (O(1)) 
for lookups, insertions, and deletions.

Flexible Usage:
Unlike some languages that offer separate data structures 
for arrays, lists, dictionaries, or objects, Lua uses 
tables for all these purposes. This means you can treat 
a table as a list (if you use sequential numeric keys) 
or as a dictionary (if you use arbitrary keys).

Example Usage as a Hash Map:
In the Two Sum example, the table map is used to 
associate a number with its index in the array:]]
    local map = {} -- Table to act as a hash map to store numbers and their indices
    --[[ipairs(nums)
ipairs is a built-in Lua function designed for iterating over 
tables with consecutive integer keys, starting from 1.
It returns an iterator function that, on each iteration, 
gives you a pair: an index (i) and the corresponding value (num) from the table.
This iterator continues until it encounters the first nil value in the sequence.]]
--здесь мы получаем значение в переменную num и итератор индекс в переменную i
    --[[ пример использования
    local nums = {10, 20, 30, 40}

    for i, num in ipairs(nums) do
        print("Index:", i, "Value:", num)
    end
]]
    -- Loop through each element of the array using ipairs (which returns both index and value)
    for i, num in ipairs(nums) do
        local complement = target - num -- Calculate the complement needed to reach the target

        -- Check if the complement exists in our map (i.e., if it was seen earlier in the array)
        if map[complement] then
            -- If found, return the pair of indices (the one stored in map and the current index)
            return { map[complement], i }
        end

        -- Otherwise, store the current number with its index in the map
        map[num] = i -- Stores the index 'i' under the key 'num'
    end

    -- Return an empty table if no valid pair is found
    return {}
end

-- Main program starts here

-- Prompt the user to enter the size of the array
io.write("Enter the size of the array: ")
local size = tonumber(io.read())

-- Create an empty table to store the user's numbers
local nums = {}

-- Prompt the user to input each element of the array
for i = 1, size do
    io.write("Enter element " .. i .. ": ")
    nums[i] = tonumber(io.read())
end

-- Prompt the user to input the target number
io.write("Enter the target number: ")
local target = tonumber(io.read())

-- Calculate the result using the twoSum function
local result = twoSum(nums, target)

-- Display the results
--[[In Lua, the # operator is used to obtain the "length" of an array-like table. 
Like: result.Length == 2]]
if #result == 2 then
    print("The indices are: " .. result[1] .. " and " .. result[2])
else
    print("No valid pair found that adds up to " .. target)
end
