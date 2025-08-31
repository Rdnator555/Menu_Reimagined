--[[
local base = {}
base.debug = false
base.CharacterMenuSprite = Sprite()
base.VectorBigCharSprite = Vector(-39, -15)
base.VectorStreak = Vector(6, 125)
base.VectorDifficulty = Vector(326, 105)
base.VectorSeed = Vector(311, 30)
base.VectorEasterEggs = Vector(365, 223)
base.VectorSprite = Vector(196.5, 77) --0, 0) --
base.VectorMarks = Vector(41, 35)
base.VectorSwap = Vector(15, 35)
base.VectorYeeet = Vector(3000, -50)
base.VectorCarousel = Vector(2.4, 2.75) --Vector(-100, -13)
base.VectorCarFix = Vector(-40, -7.5)
base.VectorOffsetCarousel = Vector(0, 0)
base.VectorEdenTokens = Vector(120, 190)
base.VectorNumStreak = Vector(10, 145)
base.CarouselAngle = 270
base.AngleCarousel = 0
base.InputDelay = 8
base.IsMenuChange = false
base.BitwiseMenu = ButtonActionBitwise.ACTION_CONSOLE|ButtonActionBitwise.ACTION_MENUTAB|
    ButtonActionBitwise.ACTION_MENULT| --ButtonActionBitwise.ACTION_MENURT|
    ButtonActionBitwise.ACTION_MENUDOWN|ButtonActionBitwise.ACTION_MENUUP|ButtonActionBitwise.ACTION_MENUBACK|
    ButtonActionBitwise.ACTION_FULLSCREEN
--79856896



base.StartImages = {
    [1] = nil,
    [2] = nil,
    State = {
        Delay = 6,
        CurFrame = 0,
        MaxFrame = 120,
        Size = Vector(0, 0),
        IsPlaying = false
    }
}

base.StartImagesSizes = {
    [1] = Vector(112, 138),
    [2] = Vector(161, 114),
    [3] = Vector(152, 128),
    [4] = Vector(59, 96),
    [5] = Vector(86, 117),
    [6] = Vector(59, 95),
    [7] = Vector(75, 74),
    [8] = Vector(47, 115),
    [9] = Vector(69, 84),
    [10] = Vector(69, 84),
    [11] = Vector(69, 84),
    [12] = Vector(68, 94),
    [13] = Vector(89, 94),
    [14] = Vector(68, 64),
    [15] = Vector(88, 87),
    [16] = Vector(90, 89),
    [17] = Vector(72, 70),
    [18] = Vector(80, 79),
    [19] = Vector(61, 95),
    [20] = Vector(61, 95),
    [21] = Vector(132, 95),
    [22] = Vector(61, 95),
    [23] = Vector(181, 119),
    [24] = Vector(84, 86),
    [25] = Vector(84, 86),
    [26] = Vector(57, 90),
    [27] = Vector(56, 103),
    [28] = Vector(96, 88),
    [29] = Vector(93, 101),
    [30] = Vector(83, 73),
    [31] = Vector(83, 74),
    [32] = Vector(105, 80),
    [33] = Vector(179, 94),
    [34] = Vector(179, 128),
    [35] = Vector(85, 107),
    [36] = Vector(75, 102),
    [37] = Vector(66, 133),
    [38] = Vector(130, 85),
    [39] = Vector(130, 85),
    [40] = Vector(136, 41),
    [41] = Vector(121, 111),
    [42] = Vector(105, 111),
    [43] = Vector(115, 114),
    [44] = Vector(114, 98),
    [45] = Vector(95, 74),
    [46] = Vector(58, 94),
    [47] = Vector(85, 109),
    [48] = Vector(87, 108),
    [49] = Vector(111, 138),
    [50] = Vector(40, 79),
    [51] = Vector(82, 104),
    [52] = Vector(58, 70),
    [53] = Vector(98, 99),
    [54] = Vector(125, 104),
    [55] = Vector(68, 26),
    [56] = Vector(92, 30)
}

--4294967295  --79856896|ButtonActionBitwise.ACTION_BOMB|ButtonActionBitwise.ACTION_PILLCARD

--[[
    ButtonActionBitwise.ACTION_BOMB|ButtonActionBitwise.ACTION_MENUUP|ButtonActionBitwise.ACTION_MENUDOWN|
    ButtonActionBitwise.ACTION_PILLCARD|ButtonActionBitwise.ACTION_MENUBACK|ButtonActionBitwise.ACTION_MENUTAB
] ]

local time = 0
base.Cursor = {}

---@type table<string,table<string,NewCharacterSheet>>
base.Index = {}


---@type table<string,table<string,CharacterMenuSheet>>
base.OldCharacterMenuTable = {}
---@type table<string,NewCharacterSheet>
base.NewCharacterMenuTable = {}
---@type table<string,table<string,NewCharacterSheet>>
base.CharacterMenuTable = {}

base.CarouselSprite = {}

---@type table<string,string>
base.CharacterMenuTypes = {
    [1] = "Normal",
    [2] = "Tainted"
}

base.CharMenuSprites = {
    BigCharSprite = Sprite(),
    BG = Sprite(),              --Done
    GreedMark = Sprite(),       --Done
    Pin = Sprite(),             --Done
    Paper = Sprite(),           --Done
    BloodMark = Sprite(),
    Streak = Sprite(),          --Done, needs rendering of streak value
    Marks = Sprite(),           --Needs code to change LayerStates
    Seeds = Sprite(),           --Needs rendering of the seed
    CharacterSprite = Sprite(), --TO BE DONE
    White = Sprite(),           --Done
    Swap = Sprite(),            --Done
    Difficulty = Sprite(),      --Done
    SpecialSeeds = Sprite(),    --Needs to check
    SheetBG = Sprite()
}



base.IsInit = false

---@alias CharacterMenuType number

---@class Cursor
---@field MenuType string
---@field CharSheetNum number
---@field NextCharSheetNum number
---@field BGSpriteSheet table<string, string>
---@field InputDelay number


---@type NewCharacterSheet
base.IndexMet = {
    ["#CLASS"] = {},
    Id = -1,
    Name = "NULL",
    CharacterSprite = Sprite("blank.anm2"),
    SheetSprite = Sprite("blank.anm2"),
    Background = Sprite("blank.anm2"),
    IsUnlocked = false,
    MenuCode = function() return end
}

--Includes Character Sprite and Is Unlocked, defaults to normal bg and the rest. Marks will be handled by the original menu
---@class CharacterMenuSheet @Id or Name is mandatory.
---@field Id?               PlayerType|number
---@field Name?             string
---@field CharacterSprite   Sprite
---@field SheetSprite?      Sprite
---@field IsUnlocked        function
---@field MenuCode?         function
---@field Position?         number

--Includes Character Sprite and Is Unlocked, defaults to normal bg and the rest. Marks will be handled by ME
---@class NewCharacterSheet @Each new character Menu
---@field ["#CLASS"]?       table<string>
---@field Id?               PlayerType|number
---@field Name?             string
---@field CharacterSprite   Sprite|string
---@field IsUnlocked        boolean
---@field SheetSprite?      Sprite
---@field Background?        Sprite
---@field MenuCode?         function
---@field MenuType?         string
---@field Position?         number



function base:Init()
    if base.debug then print("INIT_MENU") end
    base.OldCharacterMenuTable = {}
    base.NewCharacterMenuTable = {}
    base.CharacterMenuTable = {}
    ---@type Cursor
    base.Cursor = {
        MenuType = "Normal",
        CharSheetNum = 1,
        NextCharSheetNum = 1,
        BGSpriteSheet = {
            ["Normal"] = "gfx/ui/main menu/charactermenu.png",
            ["Tainted"] = "gfx/ui/main menu/charactermenualt.png"
        },
        InputDelay = 0,
    }
    base.Index = {}
    base.CharMenuSprites = {}

    base.CharacterMenuTypes = {
        [1] = "Normal",
        [2] = "Tainted"
    }

    base.CharMenuSprites.BigCharSprite = Sprite(CharacterMenu.GetBigCharPageSprite():GetFilename(), true)
    base.CharMenuSprites.BigCharSprite:Play(CharacterMenu.GetBigCharPageSprite():GetDefaultAnimationName(),
        true)
    base.CharMenuSprites.BG = Sprite(CharacterMenu.GetBGSprite():GetFilename(), true)
    base.CharMenuSprites.BG:Play(CharacterMenu.GetBGSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.GreedMark = Sprite(CharacterMenu.GetBigCharPageSprite():GetFilename(), true)
    base.CharMenuSprites.GreedMark:Play("Greed", true)
    base.CharMenuSprites.BloodMark = Sprite(CharacterMenu.GetBigCharPageSprite():GetFilename(), true)
    base.CharMenuSprites.BloodMark:Play("BloodStain", true)
    base.CharMenuSprites.Pin = Sprite(CharacterMenu.GetBGSprite():GetFilename(), true)
    base.CharMenuSprites.Pin:Play(CharacterMenu.GetBGSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.Paper = Sprite(CharacterMenu.GetBGSprite():GetFilename(), true)
    base.CharMenuSprites.Paper:Play(CharacterMenu.GetBGSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.Face = Sprite(CharacterMenu.GetBGSprite():GetFilename(), true)
    base.CharMenuSprites.Face:Play(CharacterMenu.GetBGSprite():GetDefaultAnimationName(), true)

    base.CharMenuSprites.Streak = Sprite(CharacterMenu.GetWinStreakPageSprite():GetFilename(), true)
    base.CharMenuSprites.Streak:Play(CharacterMenu.GetWinStreakPageSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.Difficulty = Sprite(CharacterMenu.GetDifficultyPageSprite():GetFilename(), true)
    base.CharMenuSprites.Difficulty:Play(CharacterMenu.GetDifficultyPageSprite():GetDefaultAnimationName(),
        true)
    base.CharMenuSprites.Marks = Sprite("gfx/ui/completion_widget.anm2", true)
    base.CharMenuSprites.Marks:Play("Idle", true)
    base.CharMenuSprites.Seeds = Sprite(CharacterMenu.GetSeedPageSprite():GetFilename(), true)
    base.CharMenuSprites.Seeds:Play(CharacterMenu.GetSeedPageSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.CharacterSprite = CharacterMenu.GetCharacterPortraitSprite()
    base.CharMenuSprites.White = Sprite("gfx/white.anm2", true)
    base.CharMenuSprites.White:Play("bg", true)
    base.CharMenuSprites.White.Scale = Vector(2, 2)
    base.CharMenuSprites.Swap = Sprite(CharacterMenu.GetPageSwapWidgetSprite():GetFilename(), true)
    base.CharMenuSprites.Swap:Play(CharacterMenu.GetPageSwapWidgetSprite():GetDefaultAnimationName(), true)
    base.CharMenuSprites.SpecialSeeds = Sprite(CharacterMenu.GetEastereggPageSprite():GetFilename(), true)
    base.CharMenuSprites.SpecialSeeds:Play(CharacterMenu.GetEastereggPageSprite():GetDefaultAnimationName(),
        true)
    base.CharMenuSprites.SheetBG = Sprite(CharacterMenu.GetBigCharPageSprite():GetFilename(), true)
    base.CharMenuSprites.SheetBG:Play(CharacterMenu.GetBigCharPageSprite():GetDefaultAnimationName(), true)
    local layers = base.CharMenuSprites.SheetBG:GetAllLayers()

    for k, v in ipairs(layers) do
        if v:GetName() == "Background" then
            v:SetVisible(true)
        else
            v:SetVisible(false)
        end
    end


    base.IsInit = true
    --[[for i, v in ipairs(CharacterMenu.GetCharacterPortraitSprite():GetAllAnimationData()) do
        if v:GetName() then
            menu_reimagined.OldCharacterMenuTable[v:GetName():gsub("[_%d]", "")] = {}
            --print(v:GetName():gsub("[_%d]", ""))
        end
    end] ]
    base:GetMenuFromCharacterMenu()
    base:GetNewCharMenus()
    base:MenuCreation(base.OldCharacterMenuTable, base.NewCharacterMenuTable)
end

function base:Reload()
    base:GetMenuFromCharacterMenu()
    base:GetNewCharMenus()
    base:MenuCreation(base.OldCharacterMenuTable, base.NewCharacterMenuTable)
end

function base:GetMenuFromCharacterMenu()
    --print("GetMenuFromCharacterMenu")
    base.OldCharacterMenuTable = {
        [base.CharacterMenuTypes[1] ] = {},
        [base.CharacterMenuTypes[2] ] = {}
    }
    for k, v in pairs(base.OldCharacterMenuTable) do
        if base.debug then print(k, v) end
    end
    local numChars = CharacterMenu.GetNumCharacters()
    for i = 0, 40 do
        local player = EntityConfig.GetPlayer(i)
        --[[
        print(i, " ,", player:GetPlayerType(), " ,",
            Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH), " ,", player:IsHidden())
        print(EntityConfig.GetPlayer(i), Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH))
        --CharacterMenu.SetSelectedCharacterID(i)
        ] ]

        if EntityConfig.GetPlayer(i) and Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH) ~= "StringTable::InvalidKey" then
            local tableToInsert
            if player:IsTainted() then
                tableToInsert = base.OldCharacterMenuTable[base.CharacterMenuTypes[2] ]
            else
                tableToInsert = base.OldCharacterMenuTable[base.CharacterMenuTypes[1] ]
            end
            if base.debug then
                print(tableToInsert)
                if not player then print(i) --[[ or player:IsHidden() ] ] end
            end
            ---@type CharacterMenuSheet
            tableToInsert[Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", "")] = {
                Id = player:GetPlayerType(),
                Name = Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH),
                CharacterSprite = CharacterMenu.GetCharacterPortraitSprite(),
                SheetSprite = CharacterMenu.GetBigCharPageSprite(),
                IsUnlocked = function()
                    local player = EntityConfig.GetPlayer(tableToInsert
                        [Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", "")].Id)
                    local unlockId = player:GetAchievementID()
                    local unlocked = 0
                    local isHiddenCharacterTable = {
                        [PlayerType.PLAYER_BLUEBABY] = true,
                        [PlayerType.PLAYER_THELOST] = true,
                        [PlayerType.PLAYER_KEEPER] = true,
                        [PlayerType.PLAYER_THEFORGOTTEN] = true
                    }
                    if unlockId > 0 then
                        if base.debug then print(Isaac.GetPersistentGameData():Unlocked(unlockId), unlockId) end
                        unlocked = Isaac.GetPersistentGameData():Unlocked(unlockId) and 1 or 0
                    else
                        unlocked = 1
                        --TO DO FOR SPECIAL CHARS
                    end
                    if (player:IsHidden() or isHiddenCharacterTable[player:GetPlayerType()] == true) and unlocked == 0 then
                        unlocked = -1
                    end
                    return unlocked
                end,
                MenuCode = function(self) end,
                Position = -1
            }
        else
            error("Unable to get sprites from the character " .. characterType .. " is not supported", 2)
        end

        i = i + 1
    end
    for k, menuType in pairs(base.CharacterMenuTypes) do
        if base.debug then print(k, menuType) end
        local number = 1
        for i, v in ipairs(CharacterMenu.GetCharacterPortraitSprite():GetAllAnimationData()) do
            if v:GetName() then
                if not base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())] then
                    if base.debug then
                        print("ñ", base.OldCharacterMenuTable[menuType]
                            [base:GetLocalizedNameFromAnimationName(v:GetName())], v:GetName())
                    end
                else
                    if base.debug then
                        print(base:GetLocalizedNameFromAnimationName(v:GetName()),
                            v:GetName(), number)
                    end
                    local id = base.OldCharacterMenuTable[menuType]
                        [base:GetLocalizedNameFromAnimationName(v:GetName())].Id
                    local type = EntityConfig.GetPlayer(id):IsTainted()
                    local charSheetSprite = "gfx/ui/main menu/charactermenu.anm2"
                    local charPortrairSprite = "gfx/ui/main menu/characterportraits.anm2"
                    if type then
                        charSheetSprite = "gfx/ui/main menu/charactermenualt.anm2"
                        charPortrairSprite = "gfx/ui/main menu/characterportraitsalt.anm2"
                    end
                    base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())].SheetSprite =
                        Sprite(
                            charSheetSprite, true)
                    base.OldCharacterMenuTable[menuType]
                        [base:GetLocalizedNameFromAnimationName(v:GetName())].SheetSprite:Play(
                        v:GetName(), true)
                    base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())].CharacterSprite =
                        Sprite(
                            charPortrairSprite, true)
                    base.OldCharacterMenuTable[menuType]
                        [base:GetLocalizedNameFromAnimationName(v:GetName())].CharacterSprite:Play(
                        v:GetName(), true)
                    if base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())].IsUnlocked() == -1 then
                        base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())].Position = -1
                    else
                        base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())].Position =
                            number

                        number = number + 1
                    end
                end
            end
        end
    end
    return base.OldCharacterMenuTable
end

---@param animName string
---@return string
function base:GetLocalizedNameFromAnimationName(animName)
    local name = animName:gsub("[_%d]", "")
    if name == "JacobEsau" then name = "Jacob" end
    if name == "Bluebaby" then name = "???" end


    return name
end

function base:GetNewCharMenus()
    if base.debug then print("GetNewCharMenus") end
    
    local playerId = PlayerType.NUM_PLAYER_TYPES
    while EntityConfig.GetPlayer(playerId) do
        local player = EntityConfig.GetPlayer(playerId)
        -- if true then print("", playerId, player:GetName(), player:GetModdedMenuPortraitSprite()) end
        playerId = playerId + 1
        if base.NewCharacterMenuTable[player:GetName()] then goto CharDefined end
        ::IsOverWrite::
        local characterSheetName = Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH) ~=
            "StringTable::InvalidKey"
            and Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH) or player:GetName()
        if base.debug then print(characterSheetName) end
        local charMenuType
        if player:IsTainted() then
            charMenuType = base.CharacterMenuTypes[2]
        else
            charMenuType = base.CharacterMenuTypes[1]
        end
        if not base.NewCharacterMenuTable[charMenuType] then
            base.NewCharacterMenuTable[charMenuType] = {}
        end
        base.NewCharacterMenuTable[charMenuType][characterSheetName] = {}
        ---@type CharacterMenuSheet
        base.NewCharacterMenuTable[charMenuType][characterSheetName] = {
            Id = player:GetPlayerType(),
            Name = characterSheetName, --Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH) or
            CharacterSprite = player:GetModdedMenuPortraitSprite() and
                Sprite(player:GetModdedMenuPortraitSprite():GetFilename(), true) or Sprite(),
            SheetSprite = player:GetModdedMenuBackgroundSprite() and
                Sprite(player:GetModdedMenuBackgroundSprite():GetFilename(), true) or Sprite(), --CharacterMenu.GetBigCharPageSprite(),
            IsUnlocked = function(self)
                return 1
            end,
            MenuCode = function(self) end,
            Position = #base.NewCharacterMenuTable,
            MenuType = player:IsTainted() and "Tainted" or "Normal"
        }
        base.NewCharacterMenuTable[charMenuType][characterSheetName].CharacterSprite:Play(characterSheetName)
        base.NewCharacterMenuTable[charMenuType][characterSheetName].SheetSprite:Play(characterSheetName)
        ::CharDefined::
    end

    local callbacks = Isaac.GetCallbacks("MenuReimagined_GetCharacterMenu")
    for _, callback in ipairs(callbacks) do
        --print(_, callback.Function, callback.Mod, callback.Param, callback.Priority)
        local ret = callback.Function(callback.Mod) --menu_reimagined.NewCharacterMenuTable
        if ret ~= nil then
            for menuType, tab in pairs(ret) do
                if true then print("menuType",menuType,tab) end
                if not base.NewCharacterMenuTable[menuType] then
                    base.NewCharacterMenuTable[menuType] = {}
                    table.insert(base.CharacterMenuTypes, menuType)
                end
                for k, v in pairs(ret[menuType]) do
                    if true then print("charSheet",k,v.Name, v["#CLASS"]) end
                    if not base.NewCharacterMenuTable[menuType][k] then base.NewCharacterMenuTable[menuType][k] = {} 
                    else if true then print(k, " already exists") end
                    end
                    
                    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.NewCharacterMenuTable[menuType][k])
                end
            end
            --base.NewCharacterMenuTable = ret
        end
    end

    ---@param key string|number
    ---@param chartable NewCharacterSheet
    for menuType, charList in pairs(base.NewCharacterMenuTable) do
        --if true then print(menuType,charList) end
        for key, chartable in pairs(charList) do
            local wasLoaded, errorCode = true, 0
            if chartable["#CLASS"] then
                if true then print(key) end
                --print(chartable["#CLASS"], type(chartable["#CLASS"]))
                for i, v in ipairs(chartable["#CLASS"]) do
                    print(key,v)
                    if base.debug then print(v) end
                    if v == "IGNORE" then
                        goto ignore
                    elseif v == "INVISIBLE" then
                        ---#Region Code to hide if not unlocked

                        ---#EndRegion
                    elseif v == "HASMENUCODE" then
                        ---#Region Code to run the MenuCode if exist
                        wasLoaded, errorCode = pcall(chartable.MenuCode())
                        ---#EndRegion
                    end
                end
            end
            ::ignore::
            if not wasLoaded then
                if type(key) == "string" then
                    if base.debug then
                        print("The character: " ..
                            key .. " didn't load properly. Error code: " .. errorCode)
                    end
                else
                    if base.debug then
                        print("The character: " ..
                            chartable.Name .. " didn't load properly. Error code: " .. errorCode)
                    end
                end
            end
        end
    end
end

---@param oldMenuTable table<string,table<string,CharacterMenuSheet>>
---@param newMenuTable table<string,NewCharacterSheet>
function base:MenuCreation(oldMenuTable, newMenuTable)
    if base.debug then print("MenuCreation") end
    if base.debug then print("NewMenu", oldMenuTable, newMenuTable) end
    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(oldMenuTable, base.CharacterMenuTable)
    for menuType, v in pairs(base.CharacterMenuTable) do
        for k, iv in pairs(v) do
            if base.debug then print(iv.Name) end
            if iv.Position < 0 or iv.SheetSprite == nil then
                if base.debug then print("erased") end
                v[k] = nil
            end
        end
    end
    local keys = {
        "#CLASS",
        "Id",
        "Name",
        "CharacterSprite",
        "IsUnlocked",
        "SheetSprite",
        "Background",
        "MenuCode",
        "MenuType",
        "Position"
    }
    if newMenuTable then
        for menuType, table in pairs(newMenuTable) do
            if base.debug then print("1", menuType) end
            for k, v in pairs(newMenuTable[menuType]) do
                if true then
                    print(k, v.MenuType)
                end
                if v["#CLASS"] then
                    for i, nv in ipairs(v["#CLASS"]) do
                        local ToIgnore = false
                        if nv == "IGNORE" then
                            ToIgnore = true
                            if true then print("Ignored ",k) end
                        end
                        if ToIgnore then goto mcIgnore end
                    end
                    if v.MenuType and not base.CharacterMenuTypes[v.MenuType] then
                        if not base.CharacterMenuTable[v.MenuType] then
                            base.CharacterMenuTable[v.MenuType] = {}
                        end
                    end
                end
                --print(k, v, v.CharacterSprite:GetFilename():len(), v.SheetSprite:GetFilename():len())
                if (v.CharacterSprite:GetFilename():len() == 0 or v.SheetSprite:GetFilename():len() == 0) then
                    if base.debug then print(v.Name .. " has no sprites") end
                    goto mcIgnore
                end
                if v.SheetSprite:GetLayer("Background") == nil then
                    --To do for rendering current bg... FUCK
                end
                if base.debug then print("2", v.Name, v.MenuType, menuType) end
                if base.CharacterMenuTable[v.MenuType] then
                    local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.CharacterMenuTable[v.MenuType])
                    base.CharacterMenuTable[v.MenuType][k] = {}
                    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.CharacterMenuTable[v.MenuType][k])
                    base.CharacterMenuTable[v.MenuType][k].Position = pos + 1
                else
                    local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.CharacterMenuTable[v.MenuType])
                    base.CharacterMenuTable[v.MenuType] = {}
                    base.CharacterMenuTable[v.MenuType][k] = {}
                    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.CharacterMenuTable[v.MenuType][k])
                    base.CharacterMenuTable[v.MenuType][k].Position = pos + 1
                end
                ::mcIgnore::
            end
        end
    end



    for menuType, charSheet in pairs(base.CharacterMenuTable) do
        base.Index[menuType] = {}
        if base.debug then print(menuType, charSheet) end
        for i, v in pairs(charSheet) do
            local id = v.Id
            if base.debug then print(id, v.Name) end

            if base.debug then print(id, v.Position, v.Name) end
            if (id and v.Position >= 0) then
                base.Index[menuType][v.Position] = {}
                MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.Index[menuType][v.Position])
            else
                if base.debug then print(k, "has no id, fix it, dork") end
            end
        end
    end

    for menuType, _ in pairs(base.Index) do
        if base.debug then print(menuType, _) end
        local charPortrairSprite = "gfx/ui/main menu/characterportraits.anm2"
        local charSheetSprite = "gfx/ui/main menu/charactermenu.anm2"
        if menuType == "Tainted" then
            charPortrairSprite = "gfx/ui/main menu/characterportraitsalt.anm2"
            charSheetSprite = "gfx/ui/main menu/charactermenualt.anm2"
        end
        local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.Index[menuType]) + 1
        if base.debug then print(pos) end
        ---@type NewCharacterSheet
        local random = {
            Name = "Random",
            CharacterSprite = Sprite(charPortrairSprite, true),
            SheetSprite = Sprite(charSheetSprite, true),
            IsUnlocked = function(self)
                return 1
            end,
            Position = pos
        }
        random.CharacterSprite:Play("00_Random", true)
        random.SheetSprite:Play("00_Random", true)
        base.Index[menuType][pos] = {}
        MENU_REIMAGINED.CORE.HELPER:CopyOverTable(random, base.Index[menuType][pos])
    end
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_RENDER, function()
    if Isaac.IsInGame() and base.IsInit then
        if base.debug then print("del all") end
        base.IsInit = false
        base.IsLoaded = false
    end
end)

function base:OnMenuRender()
    if base.PreviousMenuType ~= MenuManager.GetActiveMenu() then
        base.PreviousMenuType = MenuManager.GetActiveMenu()
        if MenuManager.GetActiveMenu() == MainMenuType.CHARACTER then
            MenuManager.SetInputMask(base.BitwiseMenu)
        else
            MenuManager.SetInputMask(4294967295)
        end
    end
    if base.IsLoaded and MenuManager.GetActiveMenu() ~= MainMenuType.CHARACTER then
        MenuManager.SetInputMask(4294967295)
    end
    if base.IsInit and base.IsLoaded then
        base:RenderMenu()
    end
end

--LOVESICK:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, menu_reimagined.OnMenuRender)
MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_MAIN_MENU_RENDER, CallbackPriority.LATE, base.OnMenuRender)

function base:OnRenderInputs()
    if base.IsInit and not base.IsLoaded then
        base:Init()
        base.IsLoaded = true
    end
    if MenuManager.GetActiveMenu() == MainMenuType.CHARACTER then
        local screenViewPos = MenuManager.GetViewPosition() -
            Vector(Isaac.GetScreenWidth() / 2, Isaac.GetScreenHeight() / 2)
        if screenViewPos.X == -720 and screenViewPos.Y == -945 then
            --Todo for seed here
        elseif screenViewPos.X == -240 and screenViewPos.Y == -945 then
            if Input.IsActionTriggered(ButtonAction.ACTION_MENULEFT, 0) and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
                base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum - 1
                SFXManager():Play(SoundEffect.SOUND_CHARACTER_SELECT_LEFT)
            elseif Input.IsActionTriggered(ButtonAction.ACTION_MENURIGHT, 0) and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
                base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + 1
                SFXManager():Play(SoundEffect.SOUND_CHARACTER_SELECT_RIGHT)
            end
            if Input.IsActionPressed(ButtonAction.ACTION_MENULEFT, 0) or Input.IsActionPressed(ButtonAction.ACTION_MENURIGHT, 0) then
                base.Cursor.InputDelay = base.Cursor.InputDelay + 1
                if base.Cursor.InputDelay >= base.InputDelay and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
                    if Input.IsActionPressed(ButtonAction.ACTION_MENULEFT, 0) then
                        base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum - 1
                        SFXManager():Play(SoundEffect.SOUND_CHARACTER_SELECT_LEFT)
                    elseif Input.IsActionPressed(ButtonAction.ACTION_MENURIGHT, 0) then
                        base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + 1
                        SFXManager():Play(SoundEffect.SOUND_CHARACTER_SELECT_RIGHT)
                    end
                end
            elseif base.Cursor and base.Cursor.InputDelay and base.Cursor.InputDelay > -base.InputDelay then
                base.Cursor.InputDelay = -base.InputDelay
            end
            if base.Cursor and base.Cursor.CharSheetNum and (base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum)
                and base.CharMenuSprites.BG:GetAnimation() == "Idle" then
                if Input.IsActionTriggered(ButtonAction.ACTION_MENURT, 0) then
                    if base.debug then print("rt") end
                    local FirstVal = nil
                    local IsNext = false
                    for k, v in pairs(base.Cursor.BGSpriteSheet) do
                        if not FirstVal then FirstVal = k end
                        if IsNext then
                            IsNext = false
                            if base.debug then print(k, base.Cursor.BGSpriteSheet[k]) end
                            base.Cursor.MenuType = k
                            break
                        end
                        if base.Cursor.MenuType == k then
                            IsNext = true
                        end

                        if base.debug then print(IsNext) end
                    end
                    if IsNext then base.Cursor.MenuType = FirstVal end
                    if base.debug then print(base.Cursor.MenuType) end
                    base.CharMenuSprites.BG:Play("SwapOut", true)
                elseif Input.IsActionTriggered(ButtonAction.ACTION_MENUCONFIRM, 0) then
                    base:StartRunInMenu(base.CarouselSprite[#base.CarouselSprite])
                end
            end
        end
    end
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, base.OnRenderInputs)

---@param player any
---@param vector Vector
---@param sprite Sprite
function base:CustomCharacterOldMenu(player, vector, sprite)
    --print(player, vector, sprite:GetFilename(), type(sprite))
    --sprite.Offset = menu_reimagined.VectorYeeet
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_PRE_RENDER_CUSTOM_CHARACTER_MENU, base.CustomCharacterOldMenu)

function base:OnMenuInput(entity, inputHook, buttonAction)
    --Here the shenanigans for more stuff
    --[[if entity then
        print(entity.Type, inputHook, buttonAction)
    end
    if inputHook == InputHook.IS_ACTION_TRIGGERED then
        if buttonAction == ButtonAction.ACTION_MENUCONFIRM then
            print("Confirm")
        end
    end] ]
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_MENU_INPUT_ACTION, base.OnMenuInput)

function base:RenderMenu()
    if MENU_REIMAGINED.debug then return end
    time = time + 1

    -- 4294967295 ButtonActionBitwise.ACTION_MENUCONFIRM
    -- ButtonActionBitwise.ACTION_BOMB|ButtonActionBitwise.ACTION_FULLSCREEN|ButtonActionBitwise.ACTION_PILLCARD||ButtonActionBitwise.ACTION_MENUUP|ButtonActionBitwise.ACTION_MENUBACK|ButtonActionBitwise.ACTION_MENUDOWN

    --Yeets all previous menu
    CharacterMenu.GetBGSprite().Offset = base.VectorYeeet
    CharacterMenu.GetBigCharPageSprite().Offset = base.VectorYeeet
    CharacterMenu.GetWinStreakPageSprite().Offset = base.VectorYeeet
    CharacterMenu.GetGreedDecoSprite().Offset = base.VectorYeeet
    CharacterMenu.GetCharacterPortraitSprite().Offset = base.VectorYeeet
    CharacterMenu.GetDifficultyOverlaySprite().Offset = base.VectorYeeet
    CharacterMenu.GetSeedPageSprite().Offset = base.VectorYeeet
    CharacterMenu.GetTaintedBGDecoSprite().Offset = base.VectorYeeet
    CharacterMenu.GetDifficultyPageSprite().Offset = base.VectorYeeet
    CharacterMenu:GetPageSwapWidgetSprite().Offset = base.VectorYeeet
    CharacterMenu.GetEastereggPageSprite().Offset = base.VectorYeeet



    --Copies the normal menu into the current one
    base.CharMenuSprites.Seeds:SetFrame(CharacterMenu.GetSeedPageSprite():GetAnimation(),
        CharacterMenu.GetSeedPageSprite():GetFrame())
    base.CharMenuSprites.Difficulty:SetFrame(CharacterMenu.GetDifficultyPageSprite():GetAnimation(),
        CharacterMenu.GetDifficultyPageSprite():GetFrame())
    base.CharMenuSprites.Streak:SetFrame(CharacterMenu.GetWinStreakPageSprite():GetAnimation(),
        CharacterMenu.GetWinStreakPageSprite():GetFrame())
    base.CharMenuSprites.BigCharSprite:SetFrame(CharacterMenu.GetBigCharPageSprite():GetAnimation(),
        CharacterMenu.GetBigCharPageSprite():GetFrame())

    --menu_reimagined.CharMenuSprites.BG:SetFrame(CharacterMenu.GetBGSprite():GetAnimation(), CharacterMenu.GetBGSprite():GetFrame())

    if base.CharMenuSprites.BG:IsFinished("SwapOut") then
        base.CharMenuSprites.BG:ReplaceSpritesheet(3,
            base.Cursor.BGSpriteSheet[base.Cursor.MenuType], true)
        base.CharMenuSprites.BG:Play("SwapIn", true)
        base.CharMenuSprites.SheetBG:ReplaceSpritesheet(0,
            base.Cursor.BGSpriteSheet[base.Cursor.MenuType], true)
        base.CarouselSprite = {}
    elseif base.CharMenuSprites.BG:IsFinished("SwapIn") then
        base.CharMenuSprites.BG:Play(base.CharMenuSprites.BG:GetDefaultAnimationName())
        base.CarouselSprite = MENU_REIMAGINED.CORE.HELPER:OldOrganizeTable(
            base.Index[base.Cursor.MenuType],
            base.Cursor.CharSheetNum, base.CarouselAngle)
    end

    base.CharMenuSprites.Paper:SetFrame(base.CharMenuSprites.BG:GetAnimation(),
        base.CharMenuSprites.BG:GetFrame())
    base.CharMenuSprites.Pin:SetFrame(base.CharMenuSprites.BigCharSprite:GetAnimation(),
        base.CharMenuSprites.BigCharSprite:GetFrame())

    --Copies layerSTates into the menu, tint and stuff like scale. etc.
    --menu_reimagined:SpriteLayerStateCopy(menu_reimagined.CharMenuSprites.BG, CharacterMenu.GetBGSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.GreedMark, CharacterMenu.GetBigCharPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.BloodMark, CharacterMenu.GetBigCharPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.Paper, base.CharMenuSprites.BG)
    base:SpriteLayerStateCopy(base.CharMenuSprites.Pin, CharacterMenu.GetBGSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.Seeds, CharacterMenu.GetSeedPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.BigCharSprite,
        CharacterMenu.GetBigCharPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.Streak, CharacterMenu.GetWinStreakPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.Difficulty,
        CharacterMenu.GetDifficultyPageSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.CharacterSprite,
        CharacterMenu.GetCharacterPortraitSprite())
    base:SpriteLayerStateCopy(base.CharMenuSprites.SpecialSeeds,
        CharacterMenu.GetEastereggPageSprite())

    --Removes copied Offset into our sprites, tends to be overwitten so better to reset it
    base.CharMenuSprites.BigCharSprite.Offset = Vector.Zero
    base.CharMenuSprites.BG.Offset = Vector.Zero
    base.CharMenuSprites.GreedMark.Offset = Vector.Zero
    base.CharMenuSprites.BloodMark.Offset = Vector.Zero
    base.CharMenuSprites.Pin.Offset = Vector.Zero
    base.CharMenuSprites.Paper.Offset = Vector.Zero
    base.CharMenuSprites.Streak.Offset = Vector.Zero
    base.CharMenuSprites.Seeds.Offset = Vector.Zero
    base.CharMenuSprites.Swap.Offset = Vector.Zero
    base.CharMenuSprites.Difficulty.Offset = Vector.Zero

    --Hides marks, just because we cant get the sprrite... i have to reimplement it...
    base.CharMenuSprites.White:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorMarks))

    base.CharMenuSprites.Paper:GetLayer(0):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.Paper:GetLayer(2):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(3):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.Paper:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorBigCharSprite))


    --BG, the actual poop and drawings
    base.CharMenuSprites.BG:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(1):SetVisible(false)
    base.CharMenuSprites.BG:GetLayer(2):SetVisible(false)
    base.CharMenuSprites.BG:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.BG:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorBigCharSprite))
    base.CharMenuSprites.BG:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(4):SetVisible(true)

    if CharacterMenu.GetDifficulty() == 2 or CharacterMenu.GetDifficulty() == 3 then
        base.CharMenuSprites.GreedMark:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorBigCharSprite))
    end



    --BG layer, this is the paper that stays when you change type to tainteds, or etc.
    if CharacterMenu.GetBGSprite():GetAnimation() == "Idle" then

    end

    --We update our cursor
    --menu_reimagined.Cursor.CharacterId = CharacterMenu.GetSelectedCharacterID()





    if base.CharMenuSprites.BG:GetAnimation() == "Idle" and true --[[menu_reimagined.Index[menu_reimagined.Cursor] ] ] then

    end

    --If not changing states (tainted or opening the menu) rendesr the carrousell
    if base.CharMenuSprites.BG:GetAnimation() == "Idle"
    --CharacterMenu.GetBGSprite():GetAnimation() == "Idle" or
    --[[(CharacterMenu.GetBGSprite():IsPlaying("SwapOut") and not CharacterMenu.GetBGSprite():WasEventTriggered("Sound")
            or CharacterMenu.GetBGSprite():IsPlaying("SwapIn") and CharacterMenu.GetBGSprite():WasEventTriggered("Sound"))] ]
    then
        --or (not CharacterMenu.GetBGSprite():WasEventTriggered("Sound") and not ) then
        --function for carousel chars, giving category

        --menu_reimagined.CharMenuSprites.BigCharSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,menu_reimagined.VectorBigCharSprite))

        if base.Cursor.MenuType == "Normal" then
            base.CharMenuSprites.BloodMark = Sprite("gfx/ui/main menu/charactermenu.anm2")
        elseif base.Cursor.MenuType == "Tainted" then
            base.CharMenuSprites.BloodMark = Sprite("gfx/ui/main menu/charactermenualt.anm2")
        end
        base.CharMenuSprites.BloodMark:Play("BloodStain", true)
        base:RenderCharacterCarousel(base.Cursor)
    end



    --Various widgets, need to reimplement the rendering of numbers
    base.CharMenuSprites.Difficulty:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorDifficulty))
    base.CharMenuSprites.Seeds:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorSeed))
    base.CharMenuSprites.Swap:SetFrame(CharacterMenu.GetPageSwapWidgetSprite():GetAnimation(),
        CharacterMenu.GetPageSwapWidgetSprite():GetFrame())
    base.CharMenuSprites.Swap:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorSwap))
    base.CharMenuSprites.SpecialSeeds:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorEasterEggs))
    base.CharMenuSprites.SpecialSeeds:SetFrame(CharacterMenu.GetEastereggPageSprite():GetAnimation(),
        CharacterMenu.GetPageSwapWidgetSprite():GetFrame())

    base.CharMenuSprites.Pin:GetLayer(0):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(1):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(3):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.Pin:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorBigCharSprite))
    base.CharMenuSprites.Pin:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(4):SetVisible(true)


    base.CharMenuSprites.Marks:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorMarks))

    base.CharMenuSprites.Difficulty:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorDifficulty))

    base.CharMenuSprites.Streak:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorStreak))
    local streakVal = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.NEGATIVE_STREAK_COUNTER) > 0 and
        "-" .. Isaac.GetPersistentGameData():GetEventCounter(EventCounter.NEGATIVE_STREAK_COUNTER)
        or Isaac.GetPersistentGameData():GetEventCounter(EventCounter.STREAK_COUNTER)
    local streakValPos = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorNumStreak) +
        Vector(streakVal:len() * 8, 0)
    MENU_REIMAGINED.Font.Meat10:DrawString(streakVal, streakValPos.X, streakValPos.Y, KColor(0.212, 0.184, 0.176, 1))
    --We advance the sprites animations
    if time % 2 == 0 then
        base.CharMenuSprites.BG:Update()
    end
end

function base:Test()
    ---@type table<string,table<string,NewCharacterSheet>>
    local characterMenuTable = {}
    characterMenuTable.Normal = {
        ["TEST"] = {
            ["#CLASS"] = { "IGNORE" },
            Name = "test",
            CharacterSprite = CharacterMenu:GetCharacterPortraitSprite(),
            IsUnlocked = function(self)
                return 1
            end,
            MenuType = "Test" --"1"|"0"
        }

    }
    --print("CHaracterTest")
    return characterMenuTable
end

MENU_REIMAGINED:AddCallback("MenuReimagined_GetCharacterMenu", base.Test)

function base:OnSaveslotLoad(slot, isSelected, rawSlot)
    if isSelected and not Isaac.IsInGame() then
        base:Init()
    end
end

MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_POST_SAVESLOT_LOAD, CallbackPriority.EARLY, base.OnSaveslotLoad)


function base:Epiphany()
    if not Epiphany then return end

    ---@type table<string,table<string,NewCharacterSheet>>
    local characterMenuTable = {}
    characterMenuTable.Normal = {
        ["[TECHNICAL] C-Side Detect"] = {
            ["#CLASS"] = { "IGNORE" }
        }
    }
    characterMenuTable.Tarnished = {
        ["TEST"] = {
            ["#CLASS"] = {},
            Name = "test",
            CharacterSprite = CharacterMenu:GetCharacterPortraitSprite(),
            SheetSprite = Sprite(),
            IsUnlocked = function(self)
                return 1
            end,
            MenuType = "Tarnished" --"1"|"0"
        }

    }
    --print("CHaracterTest")
    return characterMenuTable
end

MENU_REIMAGINED:AddCallback("MenuReimagined_GetCharacterMenu", base.Epiphany)

function math.gsin(v)
    return math.sign(math.sin(math.rad(v))) * math.abs(math.sin(math.rad(v % 180)))
end

function math.gcos(v)
    return math.sign(math.cos(math.rad(v))) * math.abs(math.cos(math.rad(v % 180)))
end

function math.sign(v)
    return (v >= 0 and 1) or -1
end

function math.round(v, bracket)
    bracket = bracket or 1
    return math.floor(v / bracket + math.sign(v) * bracket / 2) * bracket
end

---@param cursor Cursor
function base:RenderCharacterCarousel(cursor)
    setmetatable(base.CarouselSprite, { __mode = 'kv' })
    local sign = cursor.CharSheetNum - cursor.NextCharSheetNum
    if cursor.CharSheetNum > #base.CarouselSprite then cursor.CharSheetNum = 1 end
    if cursor.CharSheetNum < 0 then cursor.CharSheetNum = #base.CarouselSprite end
    --[[while #menu_reimagined.CarouselSprite > 0 and cursor.CharSheetNum <= 0 do
        cursor.CharSheetNum = cursor.CharSheetNum + #menu_reimagined.CarouselSprite
    end
    while #menu_reimagined.CarouselSprite > 0 and cursor.CharSheetNum > #menu_reimagined.CarouselSprite do
        if cursor.CharSheetNum > 0 then
            cursor.CharSheetNum = cursor.CharSheetNum % #menu_reimagined.CarouselSprite
        end
    end
    if cursor.NextCharSheetNum > #menu_reimagined.CarouselSprite then cursor.NextCharSheetNum = 1
    elseif cursor.NextCharSheetNum < 0 then cursor.NextCharSheetNum = cursor.NextCharSheetNum + #menu_reimagined.CarouselSprite end] ]

    ---@type table<NewCharacterSheet>
    base.CarouselSprite = {}
    base.CarouselSprite = MENU_REIMAGINED.CORE.HELPER:OldOrganizeTable(base.Index[cursor.MenuType],
        cursor.CharSheetNum, base.CarouselAngle)
    local isUnlocked = false
    if base.CarouselSprite[#base.CarouselSprite].IsUnlocked() == 1 then isUnlocked = true end
    if base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer("Background") == nil then
        base.CharMenuSprites.SheetBG:Render(Isaac.WorldToMenuPosition(
            MainMenuType.CHARACTER,
            base.VectorBigCharSprite))
    end

    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(16):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(15):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(14):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(13):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(12):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(11):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(10):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(9):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(8):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(7):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(6):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(5):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(4):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(3):SetVisible(true)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(2):SetVisible(true)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(1):SetVisible(true)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(0):SetVisible(true)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:Render(Isaac.WorldToMenuPosition(
        MainMenuType.CHARACTER,
        base.VectorBigCharSprite))

    if CharacterMenu.GetDifficulty() == 1 or CharacterMenu.GetDifficulty() == 3 then
        base.CharMenuSprites.BloodMark:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorBigCharSprite))
    end

    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(16):SetVisible(not isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(15):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(14):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(13):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(12):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(11):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(10):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(9):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(8):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(7):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(6):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(5):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(4):SetVisible(isUnlocked)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(3):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(2):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(1):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:GetLayer(0):SetVisible(false)
    base.CarouselSprite[#base.CarouselSprite].SheetSprite:Render(Isaac.WorldToMenuPosition(
        MainMenuType.CHARACTER,
        base.VectorBigCharSprite))
    if base.CarouselSprite[#base.CarouselSprite].Id == PlayerType.PLAYER_EDEN or
        base.CarouselSprite[#base.CarouselSprite].Id == PlayerType.PLAYER_EDEN_B then
        local curEdenTokens = "Eden Tokens: " .. Isaac.GetPersistentGameData():GetEventCounter(EventCounter.EDEN_TOKENS)
        local edenTokenPos = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorEdenTokens)
        MENU_REIMAGINED.Font.Meat16:DrawString(curEdenTokens, edenTokenPos.X, edenTokenPos.Y,
            KColor(0.212, 0.184, 0.176, 1))
    end

    --menu_reimagined.VectorCarousel = Vector(CharacterMenu.GetCharacterWheelWidth()*1.3,2.75)
    --Vector(CharacterMenu.GetCharacterWheelWidth(),CharacterMenu.GetCharacterWheelDepth()) CharacterMenu.GetCharacterWheelWidth()
    --print(menu_reimagined.CarouselSprite[1].Angle,menu_reimagined.CarouselSprite[#menu_reimagined.CarouselSprite].Angle)
    for i, v in ipairs(base.CarouselSprite) do
        local isUnlocked = false
        if base.CarouselSprite[i].IsUnlocked() == 1 then isUnlocked = true end
        if isUnlocked then
            base.CarouselSprite[i].CharacterSprite:SetFrame(0)
        else
            base.CarouselSprite[i].CharacterSprite:SetFrame(1)
        end
        --Fix For even or odd number of chars- yep, that too
        local CharFixVector = base.VectorCarFix

        local newAngle = v.Angle
        if not newAngle then return end
        local varAngle = 35
        local oddfix = 0
        if (#base.CarouselSprite % 2 == 0) then
            oddfix = -1
            CharFixVector = Vector(-1, 1) * base.VectorCarFix
            newAngle = v.Angle + base.AngleCarousel
        else
            oddfix = 1
            newAngle = v.Angle - base.AngleCarousel
        end
        if cursor.CharSheetNum ~= cursor.NextCharSheetNum then
            base.AngleCarousel = base.AngleCarousel +
                (360 / #base.CarouselSprite / (base.InputDelay * 15)) * sign
            if 360 / #base.CarouselSprite < math.abs(base.AngleCarousel) then
                base.AngleCarousel = 360 / #base.CarouselSprite *
                    math.sign(base.AngleCarousel)
            end
        end
        local fixAngle = newAngle + varAngle * math.gcos(newAngle)
        local normCircle = Vector(math.gcos(newAngle), math.gsin(newAngle))
        local newCircle = Vector(math.gcos(fixAngle) * CharacterMenu.GetCharacterWheelWidth() / 2, math.gsin(fixAngle))

        if 360 > v.Angle and v.Angle > 180 then
            --[[
            newAngle = newAngle + varAngle * math.gcos(newAngle)
            --v.Angle==270 and v.Angle or (v.Angle + (-20 + 20 * math.gsin(v.Angle))*-math.sign(math.gcos(v.Angle)) + v.Angle)/2
            menu_reimagined.CarouselSprite[i].CharacterSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
                menu_reimagined.VectorSprite +
                Vector(math.gcos(newAngle), math.gsin(newAngle)) * menu_reimagined.VectorCarousel * CharFixVector))] ]
        else
            --[[
            newAngle = newAngle + varAngle * math.gcos(newAngle)
            menu_reimagined.CarouselSprite[i].CharacterSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
                menu_reimagined.VectorSprite +
                Vector(math.gcos(newAngle), math.gsin(newAngle)) * menu_reimagined.VectorCarousel * CharFixVector))] ]
        end
        local K = (math.gsin(newAngle) + 2) * 0.8 + 0.2
        base.CarouselSprite[i].CharacterSprite.Color = Color(K, K, K, 1) --Color(K,K,K,1)
        base.CarouselSprite[i].CharacterSprite.Scale = Vector.One
        if i == 1 and fixAngle ~= base.OldAngle then
            if base.debug then
                print(fixAngle, newAngle, varAngle, math.gcos(newAngle))
                print(math.min((-(math.gsin(fixAngle) - 1) / 3 + 1 / 6), 1))
            end
            base.OldAngle = fixAngle
        end

        base.CarouselSprite[i].CharacterSprite.Scale = Vector.One *
            math.min((-(math.gsin(fixAngle) - 1) / 2 * 0.7 + 0.3), 1)
        --math.min((-(math.gsin(newAngle) - 1) / 3 + 1 / 3),1)

        --Vector.FromAngle(v.Angle)
        --print(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,(Vector.FromAngle(v.Angle))*menu_reimagined.VectorCarousel))

        --print(place.x, place.y)
        --[[base.CarouselSprite[i].CharacterSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorSprite +
            Vector(math.min(math.abs(newCircle.X), 1, math.abs((newCircle.X + 7 * normCircle.X) / 4)) *
                math.sign(newCircle.X), (newCircle.Y + normCircle.Y) / 2) * base.VectorCarousel *
            CharFixVector))] ]
        base.CarouselSprite[i].CharacterSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorSprite +
            newCircle * base.VectorCarousel * CharFixVector))
    end
    --menu_reimagined.AngleCarousel = (menu_reimagined.AngleCarousel - 0.25)
    if math.abs(base.AngleCarousel) >= 360 / #base.CarouselSprite then
        base.AngleCarousel = 0
        cursor.InputDelay = 0
        if base.debug then print(cursor.CharSheetNum, cursor.NextCharSheetNum) end
        if cursor.NextCharSheetNum == 0 then cursor.NextCharSheetNum = #base.CarouselSprite end
        if cursor.NextCharSheetNum > #base.CarouselSprite then cursor.NextCharSheetNum = 1 end
        cursor.CharSheetNum = cursor.NextCharSheetNum == 0 and #base.CarouselSprite or cursor
            .NextCharSheetNum
    end
end

---@param characterSheet NewCharacterSheet
function base:StartRunInMenu(characterSheet)
    local seed = nil
    local challenge = Challenge.CHALLENGE_NULL
    --local seed = menu_reimagined:GetCurrentSeedInput()
    --Isaac.PlayCutscene(CUTSCENE, )
    local randomNum = MENU_REIMAGINED.DEFAULT_RNG:PhantomInt(56) + 1
    local startImage = "loadimages-" .. MENU_REIMAGINED.CORE.HELPER:NumToStartingIMG(randomNum)
    local path = "gfx/ui/loadimages/"
    base.StartImages[1] = path ..
        startImage ..
        ".png" --Renderer.LoadImage(path .. startImage .. ".png")
    base.StartImages[2] = path ..
        startImage ..
        "_2.png" --Renderer.LoadImage(path .. startImage .. "_2.png")

    base.StartImages.State.IsPlaying = true
    base.StartImages.State.Size = base.StartImagesSizes[randomNum]
end

function base:RenderStartImages()
    --LOVESICK.CORE.BASE:RenderImage("gfx/ui/loadimages/loadimages-001.png",menu_reimagined.StartImagesSizes[1],
    --Vector(math.floor(Isaac.GetScreenWidth() / 2), math.floor(Isaac.GetScreenHeight() / 2))-menu_reimagined.StartImagesSizes[1]*3/4, nil, 0.5)
    local startImages = base.StartImages
    if not startImages.State.IsPlaying == true then return end
    local curImage = startImages[(startImages.State.CurFrame // startImages.State.Delay) % 2 + 1]
    if Isaac.IsInGame() then
        Game().TimeCounter = 0
    else
        if startImages.State.CurFrame == startImages.State.MaxFrame - 6 then
            if base.debug then
                print(startImages[1] .. " Starting run as " ..
                    base.CarouselSprite[#base.CarouselSprite].Name ..
                    " on difficulty " .. CharacterMenu.GetDifficulty())
            end
            Isaac.StartNewGame(base.CarouselSprite[#base.CarouselSprite].Id, nil,
                CharacterMenu.GetDifficulty(), nil)
        end
    end
    if startImages.State.CurFrame >= startImages.State.MaxFrame then
        startImages.State.IsPlaying = false
        startImages.State.CurFrame = 0
    end
    local color = Color(1, 1, 1, math.min(1, startImages.State.CurFrame / (startImages.State.MaxFrame // 4)))
    MENU_REIMAGINED.CORE.HELPER:RenderImage("gfx/black.png", Vector(250, 250),
        Vector(math.floor(Isaac.GetScreenWidth() / 2),
            math.floor(Isaac.GetScreenHeight() / 2)), 10, color) ---2*Vector(250,250)*3/4*scale
    MENU_REIMAGINED.CORE.HELPER:RenderImage(curImage, startImages.State.Size,
        Vector(math.floor(Isaac.GetScreenWidth() / 2),
            math.floor(Isaac.GetScreenHeight() / 2)), 1, color) -- - startImages.State.Size * 3 / 4
    startImages.State.CurFrame = startImages.State.CurFrame + 1
    --Isaac.IsInGame()
    --Isaac.WorldToScreen(Input.GetMousePosition(true))-menu_reimagined.StartImagesSizes[1]/2
    --local startImages = menu_reimagined.StartImages
    --if not startImages.State.IsPlaying == true then return end
    --local image = startImages[(startImages.State.CurFrame // startImages.State.Delay) % 2 + 1]
    --if MenuManager.GetActiveMenu()
    ----print(image)
    --LOVESICK.CORE.BASE:RenderImage(image, startImages.State.Size,
    --    Vector(Isaac.GetScreenWidth() / 2, Isaac.GetScreenHeight() / 2), nil, 0.004)
    --if startImages.State.CurFrame == startImages.State.MaxFrame/4 then
    --    print("Start")
    --    Isaac.StartNewGame(menu_reimagined.CarouselSprite[#menu_reimagined.CarouselSprite].Id, nil,
    --        CharacterMenu.GetDifficulty(), nil)
    --end
    --if startImages.State.CurFrame >= startImages.State.MaxFrame then
    --    startImages.State.IsPlaying = false
    --    startImages.State.CurFrame = 0
    --end
    --startImages.State.CurFrame = startImages.State.CurFrame + 1
    --if not startImages.State.IsPlaying then return end
    --startImages.State.CurFrame = startImages.State.CurFrame + 1
    --if startImages.State.CurFrame == startImages.State.MaxFrame / 4 then
    --    Isaac.StartNewGame(menu_reimagined.CarouselSprite[#menu_reimagined.CarouselSprite].Id, nil,
    --        CharacterMenu.GetDifficulty(), nil)
    --end
    ----print(startImages.State.IsPlaying, startImages.State.CurFrame)
    --local image = startImages[(startImages.State.CurFrame // startImages.State.Delay) % 2 + 1]
    --LOVESICK.CORE.BASE:RenderImage(image, startImages.State.Size,
    --    Vector(Isaac.GetScreenWidth() / 2, Isaac.GetScreenHeight() / 2))
    --if startImages.State.CurFrame >= startImages.State.MaxFrame then
    --    startImages.State.IsPlaying = false
    --    startImages.State.CurFrame = 0
    --end
    --local source = SourceQuad(Vector(0,0), Vector(Isaac.GetScreenWidth(),0), Vector(0,Isaac.GetScreenHeight()), Vector(Isaac.GetScreenWidth(),Isaac.GetScreenHeight()))
    --local dest = DestinationQuad(Vector(0,0), Vector(Isaac.GetScreenWidth(),0), Vector(0,Isaac.GetScreenHeight()), Vector(Isaac.GetScreenWidth(),Isaac.GetScreenHeight()))
    --Renderer.StartTransformation(menu_reimagined.StartImages[(startImages.State.CurFrame // startImages.State.Delay) % 2 + 1]):Render(menu_reimagined.StartImages[(startImages.State.CurFrame // startImages.State.Delay) % 2 + 1],
    --source, dest, KColor(1,1,1,1))  I HAVE NO IDEA HOW THIS SHIT WORKS, SO- SPRITE IT IS
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_RENDER, base.RenderStartImages)
MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_MAIN_MENU_RENDER, CallbackPriority.LATE, base.RenderStartImages)
--AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, menu_reimagined.RenderStartImages)


---@param sprite Sprite
---@param copyfrom Sprite
function base:SpriteLayerStateCopy(sprite, copyfrom)
    for k, v in ipairs(sprite:GetAllLayers()) do
        --print(k, v:GetLayerID())
        v:SetVisible(copyfrom:GetLayer(v:GetLayerID()):IsVisible())
        v:SetPos(copyfrom:GetLayer(v:GetLayerID()):GetPos())
        v:SetColor(copyfrom:GetLayer(v:GetLayerID()):GetColor())
        v:SetCropOffset(copyfrom:GetLayer(v:GetLayerID()):GetCropOffset())
        v:SetFlipX(copyfrom:GetLayer(v:GetLayerID()):GetFlipX())
        v:SetFlipY(copyfrom:GetLayer(v:GetLayerID()):GetFlipY())
        v:SetRotation(copyfrom:GetLayer(v:GetLayerID()):GetRotation())
        v:SetRenderFlags(copyfrom:GetLayer(v:GetLayerID()):GetRenderFlags())
        v:SetWrapSMode(copyfrom:GetLayer(v:GetLayerID()):GetWrapSMode())
        v:SetWrapTMode(copyfrom:GetLayer(v:GetLayerID()):GetWrapTMode())
    end
end

do return base end

--check 603

]]