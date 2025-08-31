local util = {}

---Get Screen coords from menu vector
---@param vectorPos Vector
---@return Vector
function util:MenuToScreenPosition(vectorPos)
    return -vectorPos + Vector(Isaac.GetScreenWidth() / 2, Isaac.GetScreenHeight() / 2)
end

---Given 2 variables, check their type and if its equal, their values, return true if they have he same values
---@param var1 Vector|any
---@param var2 Vector|any
---@return boolean
function util:IsEqual(var1, var2)
    local isEqual = false
    if type(var1) == type(var2) then
        if type(var1) == "userdata" then
            if var1.X and var2.X then
                --VectorStuff
                if (var1.X == var2.X) and (var1.Y == var2.Y) then
                    isEqual = true
                end
            else
            end
        end
    end
    return isEqual
end

---Turns a string into a table with a max character size to fit a menu
---@param inputString string
---@param maxSize number
---@return table<string>
function util:GetTrimText(inputString, maxSize)
    local result = {}
    local currentSubstring = ""
    -- Split the input string into words
    for word in inputString:gmatch("%S+") do
        -- Check if adding the next word exceeds the max size

        if #currentSubstring + #word + 1 > maxSize then
            -- If it does, save the current substring and start a new one
            table.insert(result, currentSubstring)
            currentSubstring = word
        else
            -- If it doesn't, add the word to the current substring
            if currentSubstring ~= "" then
                currentSubstring = currentSubstring .. " " .. word
            else
                currentSubstring = word
            end
        end
    end
    -- Add the last substring if it's not empty
    if currentSubstring ~= "" then
        table.insert(result, currentSubstring)
    end
    return result
end



return util


-- 801A68E0 800180C0