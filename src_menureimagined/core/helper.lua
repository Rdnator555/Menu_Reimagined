---@diagnostic disable: need-check-nil
local helper = {}

---Credits to Epiphany
--#region

function helper:Delay2Tears(delay)
  return 30 / (delay + 1)
end

function helper:Tears2Delay(tears)
  return (30 / tears) - 1
end

--#endregion

---@param fireDelay integer
---@param value integer
---@return number
function helper:AddTears(fireDelay, value)
  local currentTears = 30 / (fireDelay + 1)
  local newTears = currentTears + value

  return math.max((30 / newTears) - 1, -0.99)
end

---@param tab table
---@return number
function helper:GetTableLength(tab)
  --if #tab == 0 then return 0 end
  local count = 0
  for _ in pairs(tab) do count = count + 1 end
  return count
end

---@param fireDelay integer
---@param value integer
---@return number
function helper:MultiplyTears(fireDelay, value)
  local currentTears = 30 / (fireDelay + 1)
  local newTears = currentTears * value

  return math.max((30 / newTears) - 1, -0.99)
end

function helper:statLimiter(stat, limit, gain)
  local finalValue
  if stat <= limit then
    finalValue = math.min(limit, stat + gain)
  else
    finalValue = stat + gain
  end
  return finalValue
end

local refCollectible1, refCollectible2 = CollectibleType.COLLECTIBLE_ANARCHIST_COOKBOOK,
    CollectibleType.COLLECTIBLE_LAZARUS_RAGS

---@alias PlayerID string

---@param player EntityPlayer
---@return PlayerID
function helper:GetPlayerId(player)
  local refColl = refCollectible1
  local playerType = player:GetPlayerType()
  if playerType == PlayerType.PLAYER_LAZARUS2_B then
    refColl = refCollectible2
  end
  return tostring(player:GetCollectibleRNG(refColl):GetSeed())
end

function helper:GetLoadedModlist()
  
end

--This table copying function is made by Sanio.
---@param tableCopyFrom table
---@param tableCopyTo table
function helper:CopyOverTable(tableCopyFrom, tableCopyTo)
  for variableName, value in pairs(tableCopyFrom) do
    if type(value) == "table" then
      tableCopyTo[variableName] = {}
      helper:CopyOverTable(value, tableCopyTo[variableName])
    elseif type(value) == "userdata"
        ---@diagnostic disable-next-line: undefined-field
        and value.PlaybackSpeed ~= nil
    then
      ---@cast value Sprite
      local filename = value:GetFilename()
      local anim = value:GetAnimation()
      local overlayAnim = value:GetOverlayAnimation()
      local isPlaying = value:IsPlaying(anim)
      local isOverlayPlaying = value:IsPlaying(overlayAnim)
      local playbackSpeed = value.PlaybackSpeed
      local sprite
      if filename ~= "" then
        sprite = Sprite(filename, true)
        if isPlaying then
          sprite:Play(anim)
        else
          sprite:SetFrame(0)
        end
        if isOverlayPlaying then
          sprite:PlayOverlay(overlayAnim)
        else
          sprite:SetOverlayFrame(0)
        end
      else
        sprite = Sprite()
      end
      for k, v in pairs(value:GetAllLayers()) do
        sprite:ReplaceSpritesheet(v:GetLayerID(), v:GetSpritesheetPath(), true)
      end
      sprite.PlaybackSpeed = playbackSpeed
      tableCopyTo[variableName] = sprite
    else
      tableCopyTo[variableName] = value
    end
  end
end

-- Remove all non-digit characters and convert to number
---@param inputString string
---@return number
function helper:getIndexValue(inputString)
  local number = tonumber(inputString:gsub("%D", "")) or 0
  return number + 1 -- Increment by 1
end

---@param flags         UseFlag|GibFlag|TearFlags|DebugFlag|CacheFlag|DamageFlag|EntityFlag|GameStateFlag|ProjectileFlags|AnimRenderFlags|LevelStateFlag|ConceptionFamiliarFlag
---@param checkedFlags  UseFlag|GibFlag|TearFlags|DebugFlag|CacheFlag|DamageFlag|EntityFlag|GameStateFlag|ProjectileFlags|AnimRenderFlags|LevelStateFlag|ConceptionFamiliarFlag
---@return boolean|nil
function helper:HasBitFlags(flags, checkedFlags)
  if type(flags) ~= type(checkedFlags) then
    error("The flags arent of the same type, they are " .. type(flags) .. " and " .. type(checkedFlags), 2)
    return nil
  end
  return flags & checkedFlags == checkedFlags
end

---This function is from Eevee reunited mod, by Sanio
---This one returns a table of all the rooms of the level
---@return table
function helper.GetAllRooms()
  local collectedRooms = {}
  local rooms = MENU_REIMAGINED.Level:GetRooms()
  for i = 0, #rooms - 1 do
    local room = rooms:Get(i)
    table.insert(collectedRooms, room)
  end
  return collectedRooms
end

---@deprecated	Use PlayerManager.GetPlayers() instead
---@return EntityPlayer[]
function helper:GetAllPlayers()
  local players = {}
  for i = 0, MENU_REIMAGINED.Game:GetNumPlayers() - 1 do
    table.insert(players, Isaac.GetPlayer(i))
  end
  return players
end

--from epiphany mod, thanks and all credit to them of this function
---@param pickup EntityPickup
function helper:PickupKill(pickup)
  pickup.EntityCollisionClass = 0
  pickup:PlayPickupSound()
  pickup:Remove()
  pickup.Velocity = Vector(0, 0)
  local effect = Isaac.Spawn(EntityType.ENTITY_EFFECT, EffectVariant.POOF01, 0, pickup.Position, Vector.Zero, nil)
      :ToEffect()
  effect.Timeout = pickup.Timeout
  local sprite = effect:GetSprite()
  sprite:Load(pickup:GetSprite():GetFilename(), true)
  sprite:Play("Collect", true)
  pickup:Remove()
end

function helper:MorphCollectible(collectibleEntity, itemType)
  if itemType == nil then
    if collectibleEntity.Variant == PickupVariant.PICKUP_COLLECTIBLE then
      itemType = -1
    elseif collectibleEntity.Variant == PickupVariant.PICKUP_TRINKET then
      itemType = 0
    end
  end
  if not collectibleEntity:ToPickup():IsShopItem() then
    collectibleEntity:ToPickup():Morph(collectibleEntity.Type, collectibleEntity.Variant, itemType, false, true, true)
  else
    collectibleEntity:ToPickup():Morph(collectibleEntity.Type, collectibleEntity.Variant, itemType, true, true, true)
  end
end

---Get Screen coords from menu vector
---@param vectorPos Vector
---@return Vector
function helper:MenuToScreenPosition(vectorPos)
  return -vectorPos + Vector(Isaac.GetScreenWidth() / 2, Isaac.GetScreenHeight() / 2)
end

---Given 2 variables, check their type and if its equal, their values, return true if they have he same values
---@param var1 Vector|any
---@param var2 Vector|any
---@param needExact? boolean
---@param decimals? integer
---@return boolean
function helper:IsEqual(var1, var2, needExact, decimals)
  local isEqual = false
  decimals = decimals or 1
  if type(var1) == type(var2) then
    if type(var1) == "userdata" then
      if var1.X and var2.X then
        if needExact then
          --VectorStuff
          if (var1.X == var2.X) and (var1.Y == var2.Y) then
            isEqual = true
          end
        else
          if (math.round(var1.X, decimals) == math.round(var2.X, decimals))
              and (math.round(var1.Y, decimals) == math.round(var2.Y, decimals)) then
            isEqual = true
          end
        end
      else
      end
    elseif type(var1) == "number" then
      if needExact then
        if var1 == var2 then
          return true
        end
      else
        if math.round(var1, decimals) == math.round(var2, decimals) then

        end
      end
    end
  end
  return isEqual
end

--Function that returns when a Keyboard is pressed, returns table of keys, string value and isTriggered
---@return table
function helper:KeyboardToChar()
  local keyTable = {}
  for i = 0, 4, 1 do
    for k, v in pairs(Keyboard) do
      local IsTrigger = nil
      local value     = nil
      if Input.IsButtonTriggered(v, i) then
        value = k:gsub("KEY_","")
        IsTrigger = true
      elseif Input.IsButtonPressed(v, i) then
        value = k:gsub("KEY_","")
        IsTrigger = false
      end
      if value then
        table.insert(keyTable,{["Key"]=v,["IsTrigger"]=IsTrigger,["Value"]=value})
      end
    end
  end
  return keyTable
end

--Function thet returns a list of ButtonActions, isTriggered and more
---@return table
function helper:ButtonActionToChar()
  local keyTable = {}
  for i = 0, 4, 1 do
    for k, v in pairs(ButtonAction) do
      local IsTrigger = nil
      local value     = nil
      if Input.IsButtonTriggered(v, i) then
        value = k:gsub("KEY_","")
        IsTrigger = true
      elseif Input.IsButtonPressed(v, i) then
        value = k:gsub("KEY_","")
        IsTrigger = false
      end
      if value then
        print(value)
        table.insert(keyTable,{["Key"]=v,["IsTrigger"]=IsTrigger,["Value"]=value})
      end
    end
  end
  return keyTable
end

---PAAAAAAAAAAINNNNNNNNNNN----- anyways, carousel table rendering organizing function.
---
--- Function to organize a table based on a specific starting index
---@param inputTable table The table to organize
---@param startIndex number The index to start organizing from
---@param invert? boolean @default true Whether to invert the order of insertion
---@param offset? number @default 270 The starting angle offset
---@return table
function helper:OrganizeTable(inputTable, startIndex, offset, invert)
  -- Set default values for optional parameters
  invert = invert == nil and true or invert -- Default to true if nil
  offset = offset or 270                    -- Default to 270 if nil

  -- Create a new table to hold the organized values
  local result = {}
  setmetatable(result, { __mode = 'kv' })

  -- Get the length of the input table
  local length = #inputTable
  if startIndex > length then
    startIndex = startIndex % length
  end
  local anglePass = 360 / length -- Calculate the angle increment/decrement

  -- Start with the value at the given index and insert it into the result table
  table.insert(result, inputTable[startIndex])

  -- Initialize indices for the next and previous elements
  local nextIndex = startIndex + 1 -- Index for the next element
  local prevIndex = startIndex - 1 -- Index for the previous element

  -- Continue looping until the result table is filled
  while #result < length do
    -- Check and add the next element, wrapping around if necessary
    if nextIndex > length then
      nextIndex = 1 -- Wrap to the first element
    end
    if inputTable[nextIndex] then
      if invert then
        table.insert(result, 1, inputTable[nextIndex])
      else
        table.insert(result, inputTable[nextIndex])
      end
    end

    -- Check and add the previous element, wrapping around if necessary
    if prevIndex < 1 then
      prevIndex = length -- Wrap to the last element
    end
    if inputTable[prevIndex] and prevIndex ~= nextIndex then
      if invert then
        table.insert(result, 1, inputTable[prevIndex])
      else
        table.insert(result, inputTable[prevIndex])
      end
    end


    -- Move to the next and previous indices
    nextIndex = nextIndex + 1
    prevIndex = prevIndex - 1
  end
  for index = 1, length do
    -- Initialize the Angle property for each value
    --result[index].PosVector = (offset)  -- Default value

    -- Set the angle based on the specified logic
    local angle = 0
    if index == length then
      angle = offset
      result[index].Angle = (angle + offset)
      result[index].NewAngle = angle
    elseif index == 1 then
      if length % 2 == 0 then
        --print("even")
        result[index].Angle = ((length // 2) * anglePass)
        result[index].NewAngle = (result[index].Angle + offset)
      else
        --print("odd")
        result[index].Angle = (anglePass * ((length - index) // 2))
        result[index].NewAngle = ((math.abs((-math.gcos(angle) + 1) / 2)
          * math.sign(math.gsin(angle)) * anglePass + angle + offset) + result[index].Angle) / 2 --result[index].Angle)
      end
    elseif index % 2 == 0 then
      angle = -anglePass * ((length - index + 1) // 2)
      result[index].Angle = (angle + offset)
      result[index].NewAngle = ((math.abs((-math.gcos(angle) + 1) / 2)
        * math.sign(math.gsin(angle)) * anglePass + angle + offset) + result[index].Angle) / 2 --result[index].Angle)/2
    else
      angle = (anglePass * ((length - index + 1) // 2))                                        --offset + anglePass * ((length-index+1) / 2)
      result[index].Angle = (angle + offset)
      result[index].NewAngle = ((math.abs((-math.gcos(angle) + 1) / 2)
        * math.sign(math.gsin(angle)) * anglePass + angle + offset) + result[index].Angle) / 2 --result[index].Angle)/2
      --*math.sign(math.gsin(angle)))
      --  + angle//180*180) * math.sign(math.gsin(angle)))%360
    end

    --*math.sign(math.gsin(angle)))

    --  + angle//180*180) * math.sign(math.gsin(angle)))%360
    -- Even index: positive angle
    result[index].PosX = math.gcos(angle + offset) * math.sign(math.gsin(angle))
    result[index].PosY = math.gsin(angle + offset)
    result[index].PosX2 = math.gcos(result[index].NewAngle)
    result[index].PosY2 = math.gsin(result[index].NewAngle)
  end
  return result
end

--- Function to organize a table based on a specific starting index
---@param inputTable table The table to organize
---@param startIndex number The index to start organizing from
---@param invert? boolean @default true Whether to invert the order of insertion
---@param offset? number @default 270 The starting angle offset
---@return table
function helper:OrganizeTable2(inputTable, startIndex, offset, invert)
  -- Set default values for optional parameters
  invert = invert == nil and true or invert -- Default to true if nil
  offset = offset or 270                    -- Default to 270 if nil

  -- Create a new table to hold the organized values
  local result = {}
  setmetatable(result, { __mode = 'kv' })

  -- Get the length of the input table
  local length = #inputTable
  local anglePass = 360 / length -- Calculate the angle increment/decrement

  -- Start with the value at the given index and insert it into the result table
  table.insert(result, inputTable[startIndex])

  -- Initialize indices for the next and previous elements
  local nextIndex = startIndex + 1 -- Index for the next element
  local prevIndex = startIndex - 1 -- Index for the previous element

  -- Continue looping until the result table is filled
  while #result < length do
    -- Check and add the next element, wrapping around if necessary
    if nextIndex > length then
      nextIndex = 1 -- Wrap to the first element
    end
    if inputTable[nextIndex] then
      if invert then
        table.insert(result, 1, inputTable[nextIndex])
      else
        table.insert(result, inputTable[nextIndex])
      end
    end

    -- Check and add the previous element, wrapping around if necessary
    if prevIndex < 1 then
      prevIndex = length -- Wrap to the last element
    end
    if inputTable[prevIndex] and prevIndex ~= nextIndex then
      if invert then
        table.insert(result, 1, inputTable[prevIndex])
      else
        table.insert(result, inputTable[prevIndex])
      end
    end


    -- Move to the next and previous indices
    nextIndex = nextIndex + 1
    prevIndex = prevIndex - 1
  end

  for index = 1, length do
    -- Initialize the Angle property for each value
    --result[index].PosVector = (offset)  -- Default value

    -- Set the angle based on the specified logic
    local angle = 0
    if index == length then
      angle = offset
      result[index].Angle = (angle + offset) % 360
      result[index].NewAngle = angle
    elseif index == 1 then
      result[index].Angle = ((length // 2) * anglePass)
      result[index].NewAngle = (((length // 2) * anglePass + offset) % 360) --result[index].Angle)/2
    elseif index % 2 == 0 then
      angle = -anglePass * ((length - index + 1) // 2)
      result[index].Angle = (angle + offset) % 360
      result[index].NewAngle = ((math.abs((-math.gcos(angle) + 1) / 2)
        * math.sign(math.gsin(angle)) * anglePass + angle + offset) % 360) --result[index].Angle)/2
    else
      angle = (anglePass * ((length - index + 1) // 2))                    --offset + anglePass * ((length-index+1) / 2)
      result[index].Angle = (angle + offset) % 360
      result[index].NewAngle = ((math.abs((-math.gcos(angle) + 1) / 2)
        * math.sign(math.gsin(angle)) * anglePass + angle + offset) % 360) --result[index].Angle)/2
      --*math.sign(math.gsin(angle)))
      --  + angle//180*180) * math.sign(math.gsin(angle)))%360
    end

    --*math.sign(math.gsin(angle)))

    --  + angle//180*180) * math.sign(math.gsin(angle)))%360
    -- Even index: positive angle
    result[index].PosX = math.gcos(angle + offset) * math.sign(math.gsin(angle))
    result[index].PosY = math.gsin(angle + offset)
    result[index].PosX2 = math.gcos(result[index].NewAngle)
    result[index].PosY2 = math.gsin(result[index].NewAngle)
  end
  return result
end

--- Function to organize a table based on a specific starting index
---@param inputTable table The table to organize
---@param startIndex number The index to start organizing from
---@param invert? boolean @default true Whether to invert the order of insertion
---@param offset? number @default 270 The starting angle offset
---@return table
function helper:OldOrganizeTable(inputTable, startIndex, offset, invert)
  -- Set default values for optional parameters
  invert = invert == nil and true or invert -- Default to true if nil
  offset = offset or 270                    -- Default to 270 if nil

  -- Create a new table to hold the organized values
  local result = {}
  setmetatable(result, { __mode = 'kv' })

  -- Get the length of the input table
  local length = #inputTable
  local anglePass = 360 / length -- Calculate the angle increment/decrement

  -- Start with the value at the given index and insert it into the result table
  table.insert(result, inputTable[startIndex])

  -- Initialize indices for the next and previous elements
  local nextIndex = startIndex + 1 -- Index for the next element
  local prevIndex = startIndex - 1 -- Index for the previous element

  -- Continue looping until the result table is filled
  while #result < length do
    -- Check and add the next element, wrapping around if necessary
    if nextIndex > length then
      nextIndex = 1 -- Wrap to the first element
    end
    if inputTable[nextIndex] then
      if invert then
        table.insert(result, 1, inputTable[nextIndex])
      else
        table.insert(result, inputTable[nextIndex])
      end
    end

    -- Check and add the previous element, wrapping around if necessary
    if prevIndex < 1 then
      prevIndex = length -- Wrap to the last element
    end
    if inputTable[prevIndex] and prevIndex ~= nextIndex then
      if invert then
        table.insert(result, 1, inputTable[prevIndex])
      else
        table.insert(result, inputTable[prevIndex])
      end
    end


    -- Move to the next and previous indices
    nextIndex = nextIndex + 1
    prevIndex = prevIndex - 1
  end


  for index = 1, length do
    -- Initialize the Angle property for each value
    --result[index].PosVector = (offset)  -- Default value

    -- Set the angle based on the specified logic
    if index == length then
      result[index].Angle = (offset) -- last angle is the offset
      local sign1, sign2 = math.sign(math.cos(math.rad(offset))), math.sign(math.sin(math.rad(offset)))
      result[index].PosX = math.abs(math.cos(math.rad(offset % 180))) * sign1
      result[index].PosY = math.abs(math.sin(math.rad(offset % 180))) * sign2
    elseif index % 2 == 0 then
      local angle = offset - anglePass * ((length - index + 1) // 2)
      result[index].Angle = angle % 360 -- Even index: positive angle
      local sign1, sign2 = math.sign(math.cos(math.rad(angle))), math.sign(math.sin(math.rad(angle)))
      result[index].PosX = math.abs(math.cos(math.rad(angle % 180))) * sign1
      result[index].PosY = math.abs(math.sin(math.rad(angle % 180))) * sign2
    else
      local angle = (offset + anglePass * ((length - index + 1) // 2)) --offset + anglePass * ((length-index+1) / 2)
      result[index].Angle = angle % 360                                -- Odd index: negative angle
      local sign1, sign2 = math.sign(math.cos(math.rad(angle))), math.sign(math.sin(math.rad(angle)))
      result[index].PosX = math.abs(math.cos(math.rad(angle % 180))) * sign1
      result[index].PosY = math.abs(math.sin(math.rad(angle % 180))) * sign2
    end
  end
  return result
end

---@param num number
function helper:NumToStartingIMG(num)
  -- Convert the random to a string
  local str = tostring(num)
  -- Pad the string with zeros on the left to make it 3 characters long
  return string.format("%03d", tonumber(str))
end

---@param img string
---@param size Vector
---@param pos Vector
---@param scale Vector|number
---@param color? Color
function helper:RenderImage(img, size, pos, scale, color)
  if color == nil then color = Color.Default end
  if type(scale) == "number" then scale = Vector.One * scale end
  local imgSprite = Sprite("gfx/loadimages.anm2", true)
  imgSprite:Play(imgSprite:GetDefaultAnimationName())
  --100*100 bg centred
  --print(img)
  --print(imgSprite:GetLayer(1):GetSize())
  pos = pos - 2 * size * 3 / 4 * scale
  imgSprite:ReplaceSpritesheet(1, img, true)
  imgSprite:GetLayer(1):SetPos(size)
  imgSprite.Scale = scale
  imgSprite.Color = color
  imgSprite:Render(pos)
end

do return helper end
