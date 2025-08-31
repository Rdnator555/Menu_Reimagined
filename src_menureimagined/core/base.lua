local base = {}
base.debug = false
base.ColorFade = { X = 0.5, Y = 2, Z = 2 } -- { X = 0.85, Y = 1, Z = 1 }
base.CharacterMenuSprite = Sprite()
base.VectorTable = {
    BigCharSprite = Vector(-39, -15),
    Streak = Vector(6, 125),
    Difficulty = Vector(326, 105),
    SeedWidgetPos = Vector(311, 30),
    EasterEggs = Vector(365, 223),
    Sprite = Vector(200.5, 77),
    Marks = Vector(41, 35),
    Swap = Vector(15, 35),
    Yeeet = Vector(3000, -50),
    Carousel = Vector(2.2, 2.75),
    CarFix = Vector(-40, -7.5),
    OffsetCarousel = Vector(0, 0),
    EdenTokens = Vector(120, 190),
    NumStreak = Vector(22, 145), --Vector(10, 145),
    SeedWidgetText = Vector(337, 31),
    SeedMenuText = Vector(680, 20),
    SeedMenuScale = Vector(1.4, 1.4),
    SelectSprite = Vector(0, 0),
    BackSprite = Vector(0, 0),
    MenuView = nil,
    ScreenView = nil,
}
base.CarouselAngle = 270
base.AngleCarousel = 0
base.InputDelay = 8
base.IsMenuChange = false
base.Bitwise = {
    CharacterMenu =
    --ButtonActionBitwise.ACTION_CONSOLE|
    --ButtonActionBitwise.ACTION_MENULT|
        1 << ButtonAction.ACTION_MENUDOWN|
        1 << ButtonAction.ACTION_MENUBACK|
        1 << ButtonAction.ACTION_MENUUP|
        1 << ButtonAction.ACTION_FULLSCREEN,
    SeedMenu = 0
}

base.IdleRNG = RNG()
base.RandomRNG = RNG()
base.CurrentMenu = MainMenuType.TITLE
base.BloodMarkColor = Color(1, 1, 1, 1)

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

base.Random = {
    MenuType = 1,
    Sign = 1,
    Character = 1,
    IsPlaying = false,
    CharLoops = 0,
    MenuLoops = 0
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

base.SwapIn = {
    Size = {
        [0] = Vector(0.6, 1.4),
        [1] = Vector(0.7, 1.3),
        [2] = Vector(0.8, 1.2),
        [3] = Vector(0.85, 1.15),
        [4] = Vector(0.9, 1.1),
        [5] = Vector(0.98, 1.03),
        [6] = Vector(1.05, 0.95),
        [7] = Vector(1.03, 0.98),
        [8] = Vector(1, 1),
        [9] = Vector(1, 1),
        [10] = Vector(1, 1),
        [11] = Vector(1, 1),
        [12] = Vector(1, 1)
    },
    Position = {
        [0] = Vector(0, 324),
        [1] = Vector(0, 241),
        [2] = Vector(0, 158),
        [3] = Vector(0, 107),
        [4] = Vector(0, 57),
        [5] = Vector(0, 43),
        [6] = Vector(0, 30),
        [7] = Vector(0, 21),
        [8] = Vector(0, 12),
        [9] = Vector(0, 7),
        [10] = Vector(0, 3),
        [11] = Vector(0, 1),
        [12] = Vector(0, 0)
    }
}

base.SwapOut = {
    Size = {
        [0] = Vector(1, 1),
        [1] = Vector(1.03, 0.98),
        [2] = Vector(1.05, 0.95),
        [3] = Vector(0.9, 1.1),
        [4] = Vector(0.85, 1.15),
        [5] = Vector(0.8, 1.20),
        [6] = Vector(0.7, 1.3),
        [7] = Vector(0.6, 1.4),
        [8] = Vector(0.6, 1.4),
        [9] = Vector(0.6, 1.4),
        [10] = Vector(0.6, 1.4),
        [11] = Vector(0.6, 1.4),
    },
    Position = {
        [0] = Vector(0, 0),
        [1] = Vector(0, 0),
        [2] = Vector(0, 0),
        [3] = Vector(0, 0),
        [4] = Vector(0, 0),
        [5] = Vector(0, 79),
        [6] = Vector(0, 158),
        [7] = Vector(0, 241),
        [8] = Vector(0, 324),
        [9] = Vector(0, 324),
        [10] = Vector(0, 324),
        [11] = Vector(0, 324)
    }
}

local time = 0
---@diagnostic disable-next-line
base.Cursor = {}

---@type table<string,table<string,NewCharacterSheet>>
base.Index = {}

---@type table<string,table<string,CharacterMenuSheet>>
base.OldCharacterMenuTable = {}
---@type table<string,NewCharacterSheet>
base.NewCharacterMenuTable = {}
---@type table<string,table<string,NewCharacterSheet>>
base.CharacterMenuTable = {}

base.CarouselIndex = {}
base.CarouselSprite = {}
---@type table<string,string>
base.CharacterMenuTypes = {
    [1] = "Normal",
    [2] = "Tainted"
}

base.BGMenuSprites = {
    ["Normal"] = {
        Portrait = "gfx/ui/main menu/characterportraits.anm2",
        Sheet = "gfx/ui/main menu/charactermenu.anm2"
    },
    ["Tainted"] = {
        Portrait = "gfx/ui/main menu/characterportraitsalt.anm2",
        Sheet = "gfx/ui/main menu/charactermenualt.anm2"
    }
}

---@type table<string,string|table<string>>
base.CustomCallbacks = {
    ["MenuReimagined_GetCharacterMenu"] =
    "Runs when we get the characters after the vanilla menu is generated, return is table<menutype<charactertables[]>",
    ["MenuReimagined_CarouselRender"] =
    "Runs once per character when rendering the carousel, has the arguments status='OnSelect'|'Selected'|'OnUnselect'|'UnSelected' and PlayerType",
    ["MenuReimagined_MenuCode"] =
    "Runs after rendering the carousel, the custom code of the current selected character, params are PlayerType, and has no Return",
    ["MenuReimagined_OnModdedMenuUpdate"] =
    "Runs every time we change menu ONCE, usefull to set ButtonActionBitwise for the menu. Params are prevMenu and curMenu"
}

base.CharMenuSprites = {
    BigCharSprite = Sprite(),
    BG = Sprite(),              --Done
    BGExtra = Sprite(),         --Doing it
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
---@field NextMenuType string
---@field CharSheetNum number
---@field NextCharSheetNum number
---@field BGSpriteSheet table<string, string>
---@field BGExtra table<string, string|nil>
---@field InputDelay table<number>
---@field IsUpdateFrame boolean

---@alias CarrouselStatus
---| '"OnSelect"
---| '"Selected"
---| '"OnUnselect"
---| '"UnSelected"

---@alias CharacterTags
---| '"IGNORE"
---| '"INVISIBLE"
---| '"EDENVARIANT"

---@type NewCharacterSheet
base.IndexMet = {
    ["#TAGS"] = {},
    Id = -1,
    Name = "NULL",
    CharacterSprite = Sprite("blank.anm2"),
    SheetSprite = Sprite("blank.anm2"),
    Background = Sprite("blank.anm2"),
    IsUnlocked = false,
    MenuType = base.CharacterMenuTypes[1],
    --MenuCode = function() return end
}

--Includes Character Sprite and Is Unlocked, defaults to normal bg and the rest. Marks will be handled by the original menu
---@class CharacterMenuSheet @Id or Name is mandatory.
---@field Id?               PlayerType|number
---@field Name?             string
---@field CharacterSprite   Sprite
---@field SheetSprite?      Sprite
---@field IsUnlocked        function
-----@field MenuCode?         function
---@field Position?         number

--Includes Character Sprite and Is Unlocked, defaults to normal bg and the rest. Marks will be handled by ME
---@class NewCharacterSheet @Each new character Menu
---@field ["#TAGS"]?       table<CharacterTags>
---@field Id               PlayerType|number
---@field Name?             string
---@field CharacterSprite   Sprite
---@field IsUnlocked        function
---@field SheetSprite?      Sprite
---@field Background?        Sprite
-----@field MenuCode?         function
---@field MenuType         string
---@field Position?         number

function base:Init()
    base.OldCharacterMenuTable = {}
    base.NewCharacterMenuTable = {}
    base.CharacterMenuTable = {}
    base.CharacterMenuTypes = {}
    ---@type Cursor
    base.Cursor = {
        MenuType = "Normal",
        NextMenuType = "Normal",
        CharSheetNum = 1,
        NextCharSheetNum = 1,
        BGSpriteSheet = {
            ["Normal"] = "gfx/ui/main menu/charactermenu.png",
            ["Tainted"] = "gfx/ui/main menu/charactermenualt.png"
        },
        BGExtra = {
            ["Normal"] = nil,
            ["Tainted"] = "gfx/ui/main menu/charactermenubgextra.anm2",
        },
        InputDelay = {},
        IsUpdateFrame = false
    }
    base.Random = {
        MenuType = 1,
        Sign = 1,
        Character = 1,
        IsPlaying = false,
        CharLoops = 0,
        MenuLoops = 0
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
    base.CharMenuSprites.BGExtra = Sprite()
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
    --base.CharMenuSprites.White.Color = Color(0.5,0.5,0.5)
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
    end]]
end

function base:Reload()
    base:GetMenuFromCharacterMenu()
    base:GetNewCharMenus()
    base:MenuCreation(base.OldCharacterMenuTable, base.NewCharacterMenuTable)
    base.IsLoaded = true
end

function base:GetMenuFromCharacterMenu()
    --print("GetMenuFromCharacterMenu")
    base.OldCharacterMenuTable = {
        [base.CharacterMenuTypes[1]] = {},
        [base.CharacterMenuTypes[2]] = {}
    }
    local numChars = CharacterMenu.GetNumCharacters()
    for i = 0, 40 do
        local player = EntityConfig.GetPlayer(i)
        if EntityConfig.GetPlayer(i) and Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH) ~= "StringTable::InvalidKey" then
            local tableToInsert

            if player:IsTainted() then
                tableToInsert = base.OldCharacterMenuTable[base.CharacterMenuTypes[2]]
            else
                tableToInsert = base.OldCharacterMenuTable[base.CharacterMenuTypes[1]]
            end
            ---@type CharacterMenuSheet
            tableToInsert[Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", "")] = {
                Id = player:GetPlayerType(),
                Name = Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", ""),
                CharacterSprite = CharacterMenu.GetCharacterPortraitSprite(),
                SheetSprite = CharacterMenu.GetBigCharPageSprite(),
                IsUnlocked = function()
                    local player = EntityConfig.GetPlayer(tableToInsert
                        [Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", "")]
                        .Id)
                    local unlockId = player:GetAchievementID()
                    local unlocked = 0
                    local isHiddenCharacterTable = {
                        [PlayerType.PLAYER_BLUEBABY] = true,
                        [PlayerType.PLAYER_THELOST] = true,
                        [PlayerType.PLAYER_KEEPER] = true,
                        [PlayerType.PLAYER_THEFORGOTTEN] = true
                    }
                    if unlockId > 0 then
                        unlocked = Isaac.GetPersistentGameData():Unlocked(unlockId) and 1 or 0
                    else
                        unlocked = 1
                        --TO DO FOR SPECIAL CHARS
                        if player:GetTaintedCounterpart() then
                            if not player:GetTaintedCounterpart():IsTainted() then
                                unlocked = Isaac.GetPersistentGameData():Unlocked(player:GetTaintedCounterpart()
                                    :GetAchievementID()) and 1 or -1
                            end
                        end
                    end
                    if (player:IsHidden() or isHiddenCharacterTable[player:GetPlayerType()] == true) and unlocked == 0 then
                        unlocked = -1
                    end
                    return unlocked
                end,
                --MenuCode = function(self) end,
                Position = -1
            }
            if player:GetPlayerType() == PlayerType.PLAYER_EDEN or player:GetPlayerType() == PlayerType.PLAYER_EDEN_B then
                ---@type table<CharacterTags>
                tableToInsert[Isaac.GetLocalizedString("Players", player:GetName(), Language.ENGLISH):gsub("[ _%d]", "")]["#TAGS"] = {
                    "EDENVARIANT"
                }
            end
        else
            error("Unable to get sprites from the character " .. player:GetPlayerType() .. " is not supported", 2)
        end
        ---@diagnostic disable-next-line:need-check-nil
    end
    for k, menuType in pairs(base.CharacterMenuTypes) do
        local number = 1
        for i, v in ipairs(CharacterMenu.GetCharacterPortraitSprite():GetAllAnimationData()) do
            if v:GetName() then
                if not base.OldCharacterMenuTable[menuType][base:GetLocalizedNameFromAnimationName(v:GetName())] then
                else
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
                            number == 6 and 5 or number == 5 and 6 or number
                        print(number, base:GetLocalizedNameFromAnimationName(v:GetName()))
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
    local name = animName:gsub("[ _%d]", "")
    if name == "JacobEsau" then name = "Jacob" end
    if name == "Bluebaby" then name = "???" end


    return name
end

function base:GetNewCharMenus()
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
            --MenuCode = function(self) end,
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
                --if true then print("menuType", menuType, tab) end
                if not base.NewCharacterMenuTable[menuType] and not base.OldCharacterMenuTable[menuType] then
                    base.NewCharacterMenuTable[menuType] = {}
                    table.insert(base.CharacterMenuTypes, menuType)
                end
                for k, v in pairs(tab) do
                    if type(v) == "table" then
                        if base.OldCharacterMenuTable[menuType] and base.OldCharacterMenuTable[menuType][k] then
                            for name, charVal in pairs(v) do
                                base.OldCharacterMenuTable[menuType][k][name] = charVal
                            end
                        else
                            --if true then print("charSheet", k, v.Name, v["#TAGS"]) end
                            if not base.NewCharacterMenuTable[menuType][k] then
                                base.NewCharacterMenuTable[menuType][k] = {}
                            else
                                --if true then print(k, " already exists") end
                            end
                            if not v.SheetSprite then
                                v.SheetSprite = Sprite("gfx/ui/main menu/charactermenu.anm2", true)
                                if ret[menuType]["BGSpriteSheet"] then
                                    v.SheetSprite:ReplaceSpritesheet(0, ret[menuType]["BGSpriteSheet"], true)
                                    v.SheetSprite:Play("00_Random", true)
                                end
                            end
                            MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.NewCharacterMenuTable[menuType][k])
                        end
                    else
                        if k == "BGSpriteSheet" then
                            --if true then print(menuType,k) end
                            base.Cursor.BGSpriteSheet[menuType] = v
                        elseif k == "BGExtra" then
                            base.Cursor.BGExtra[menuType] = v
                        elseif k == "Face" then
                            if not base.BGMenuSprites[menuType] then
                                base.BGMenuSprites[menuType] = {}
                            end
                            base.BGMenuSprites[menuType].Face = v
                        end
                    end
                end
            end
        end

        ---@param key string|number
        ---@param chartable NewCharacterSheet
        for menuType, charList in pairs(base.NewCharacterMenuTable) do
            --print lenght of table
            for key, chartable in pairs(charList) do
                local wasLoaded, errorCode = true, 0
                if chartable["#TAGS"] then
                    for i, v in ipairs(chartable["#TAGS"]) do
                        if v == "IGNORE" then
                            goto ignore
                        elseif v == "INVISIBLE" then
                            ---#Region Code to hide if not unlocked

                            ---#EndRegion
                            --elseif v == "HASMENUCODE" then
                            ---#Region Code to run the MenuCode if exist
                            --wasLoaded, errorCode = pcall(chartable.MenuCode())
                            ---#EndRegion
                        end
                    end
                end
                ::ignore::
                --[[if not wasLoaded then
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
                end]]
            end
        end
    end
end

---@param oldMenuTable table<string,table<string,CharacterMenuSheet>>
---@param newMenuTable table<string,NewCharacterSheet>
function base:MenuCreation(oldMenuTable, newMenuTable)
    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(oldMenuTable, base.CharacterMenuTable)
    for menuType, v in pairs(base.CharacterMenuTable) do
        for k, iv in pairs(v) do
            if iv.Position < 0 or iv.SheetSprite == nil then
                v[k] = nil
            end
        end
    end
    local keys = {
        "#TAGS",
        "Id",
        "Name",
        "CharacterSprite",
        "IsUnlocked",
        "SheetSprite",
        "Background",
        --"MenuCode",
        "MenuType",
        "Position"
    }
    if newMenuTable then
        for menuType, table in pairs(newMenuTable) do
            if not base.CharacterMenuTable[menuType] then
                base.CharacterMenuTable[menuType] = {}
            end
            for k, v in pairs(newMenuTable[menuType]) do
                if v["#TAGS"] then
                    for i, nv in ipairs(v["#TAGS"]) do
                        local ToIgnore = false
                        if nv == "IGNORE" then
                            ToIgnore = true
                            --if true then print("Ignored ", k) end
                        end
                        if ToIgnore then goto mcIgnore end
                    end
                    if v.MenuType and not base.CharacterMenuTypes[v.MenuType] then
                        if not base.CharacterMenuTable[v.MenuType] then
                            base.CharacterMenuTable[v.MenuType] = {}
                        end
                    end
                end
                if (v.CharacterSprite:GetFilename():len() == 0 or v.SheetSprite:GetFilename():len() == 0) then
                    goto mcIgnore
                end
                if v.SheetSprite:GetLayer("Background") == nil then
                    --To do for rendering current bg... FUCK
                end
                --if true then print("newMenu ", menuType, k) end
                local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.CharacterMenuTable[v.MenuType])
                base.CharacterMenuTable[v.MenuType][k] = {}
                MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.CharacterMenuTable[v.MenuType][k])
                base.CharacterMenuTable[v.MenuType][k].Position = pos + 1
                --[[if base.CharacterMenuTable[v.MenuType] then
                    local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.CharacterMenuTable[v.MenuType])
                    base.CharacterMenuTable[v.MenuType][k] = {}
                    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.CharacterMenuTable[v.MenuType][k])
                    base.CharacterMenuTable[v.MenuType][k].Position = pos + 1
                else
                    if true then print("Doesn't exist ", menuType) end
                    --(v.MenuType) end
                    local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.CharacterMenuTable[v.MenuType])
                    base.CharacterMenuTable[v.MenuType] = {}
                    base.CharacterMenuTable[v.MenuType][k] = {}
                    MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.CharacterMenuTable[v.MenuType][k])
                    base.CharacterMenuTable[v.MenuType][k].Position = pos + 1
                end]]
                ::mcIgnore::
            end
        end
    end



    for menuType, charSheet in pairs(base.CharacterMenuTable) do
        base.Index[menuType] = {}
        if base.debug then print(menuType, charSheet, MENU_REIMAGINED.CORE.HELPER:GetTableLength(charSheet)) end
        for i, v in pairs(charSheet) do
            local id = v.Id
            if v.MenuType == nil then
                v.MenuType = menuType
            end
            if (id and v.Position >= 0) then
                base.Index[menuType][v.Position] = {}
                MENU_REIMAGINED.CORE.HELPER:CopyOverTable(v, base.Index[menuType][v.Position])
            end
        end
    end

    for menuType, _ in pairs(base.Index) do
        local charPortrairSprite = "gfx/ui/main menu/characterportraits.anm2"
        local charSheetSprite    = "gfx/ui/main menu/charactermenu.anm2"
        if base.BGMenuSprites[menuType] then
            charPortrairSprite = base.BGMenuSprites[menuType].Portrait or charPortrairSprite
            charSheetSprite = base.BGMenuSprites[menuType].Sheet or charSheetSprite
        end
        local pos = MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.Index[menuType]) + 1
        ---@type NewCharacterSheet
        local random = {
            Name = "Random",
            CharacterSprite = Sprite(charPortrairSprite, true),
            SheetSprite = Sprite(charSheetSprite, true),
            IsUnlocked = function(self)
                return 1
            end,
            Position = pos,
            MenuType = menuType
        }
        random.CharacterSprite:Play("00_Random", true)
        random.SheetSprite:Play("00_Random", true)
        if base.Cursor.BGSpriteSheet[menuType] then
            random.SheetSprite:ReplaceSpritesheet(0, base.Cursor.BGSpriteSheet[menuType], true)
        end
        base.Index[menuType][pos] = {}
        MENU_REIMAGINED.CORE.HELPER:CopyOverTable(random, base.Index[menuType][pos])
    end
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_RENDER, function()
    if Isaac.IsInGame() and base.IsInit then
        base.IsInit = false
        base.IsLoaded = false
    end
end)

local MenuActions = {}

if REPENTANCE_PLUS then
    MenuActions.ACTION_MENURT = ButtonAction.ACTION_MENURB
else
    MenuActions.ACTION_MENURT = ButtonAction.ACTION_MENURT
end



function base:OnMenuRender()
    if MenuManager.NewGetActiveMenu() == MainMenuType.GAME and MainMenu.GetSelectedElement() == 1 and MainMenu.GetContinueWidgetSprite():GetOverlayAnimation() then
        base.CharMenuSprites.White:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.Marks))
    end
    if base.IsInit and base.IsLoaded then
        base:RenderCharacterMenu()
        base:RenderSeedMenu()
    end

    --[[function b_press(idx) for i = 0, 30 do if Input.IsActionPressed(i, idx) then Isaac.RenderText(inv[i] .. "[" ..
                idx .. "]", 25, 25 + i * 5, 1, 1, 1, 1) end end end

    function b_trig(idx)
        for i = 0, 30 do
            if Input.IsActionTriggered(i, idx) then
                print(inv[i],i,idx)
                Isaac.RenderText(inv[i] .. "[" .. idx .. "]", 150, 25 + i * 5, 1, 0.5, 0.5, 1)
            end
        end
    end

    function b(...) for idx = 0, 4 do
            b_press(idx)
            b_trig(idx)
        end end

    if debug then b() end
    ]]
end

MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_MAIN_MENU_RENDER, CallbackPriority.LATE, base.OnMenuRender)

function base:OnModdedMenuUpdate(curMenu, prevMenu)
    print(curMenu, prevMenu)
    if prevMenu == MainMenuType.CHARACTER and type(curMenu) == "number" then
        print("Bit vanilla")
        MenuManager.SetInputMask(4294967295)
    elseif curMenu == MainMenuType.CHARACTER then
        print("Bit Character")
        MenuManager.SetInputMask(base.Bitwise.CharacterMenu)
    elseif curMenu == "SeedsMenu" then
        print("Bit Seeds")
        MenuManager.SetInputMask(base.Bitwise.SeedMenu)
    end
end

MENU_REIMAGINED:AddCallback("MenuReimagined_OnModdedMenuUpdate", base.OnModdedMenuUpdate)

function base:OnRenderInputs()
    --[[function b_press(idx)
        for i = 0, 30 do
            if Input.IsActionPressed(i, idx) then
                --Isaac.RenderText(inv[i].."["..idx.."]",25,25+i*5,1,1,1,1)
            end
        end
    end

    function b_trig(idx)
        for i = 0, 30 do
            if Input.IsActionTriggered(i, idx) then
                print(i, idx)
                --Isaac.RenderText(inv[i].."["..idx.."]",150,25+i*5,1,0.5,0.5,1)
            end
        end
    end

    function b(...) for idx = 0, 4 do
            b_press(idx)
            b_trig(idx)
        end end

    if debug then b() end
    ]]

    if base.IsInit and not base.IsLoaded then
        base:Init()
        base:Reload()
    else
        if MenuManager.NewGetActiveMenu() == MainMenuType.CHARACTER
            and MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(MenuManager.NewGetViewPosition()):Distance(Vector(240, 945)) <= 12 then
            base:CharacterMenuControlls()
        elseif MenuManager.NewGetActiveMenu() == "SeedsMenu" then
            base:SeedMenuControlls()
        end
    end
    for i = 0, 4, 1 do
        if Input.IsActionTriggered(MenuActions.ACTION_MENURT, i) then
            print(Input.IsActionTriggered(ButtonAction.ACTION_MENURT, i))
        end
    end
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_MAIN_MENU_RENDER, base.OnRenderInputs)

function base:CharacterMenuControlls()
    for i = 0, 4, 1 do
        if (Input.IsActionTriggered(ButtonAction.ACTION_MENURT, i)) then print("#1") end
        if not base.Cursor.InputDelay[i] then
            base.Cursor.InputDelay[i] = base.InputDelay
        end
        if Input.IsActionTriggered(ButtonAction.ACTION_MENULEFT, i) and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
            base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum - 1
            base.Cursor.IsUpdateFrame = true
            MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_CHARACTER_SELECT_LEFT, Options.SFXVolume)
        elseif Input.IsActionTriggered(ButtonAction.ACTION_MENURIGHT, i) and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
            base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + 1
            base.Cursor.IsUpdateFrame = true
            MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_CHARACTER_SELECT_RIGHT, Options.SFXVolume)
        elseif Input.IsActionTriggered(ButtonAction.ACTION_MENUTAB, i) then
            print("Set SeedsMenu")
            MenuManager.NewSetActiveMenu("SeedsMenu")
            MenuManager.NewSetViewPosition(Vector(760, 945), true)
            MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOOK_PAGE_TURN_12)
            --elseif Input.IsActionTriggered(ButtonAction.ACTION_MENUBACK, i) and not base.StartImages.State.IsPlaying and MenuManager.NewGetActiveMenu() == MainMenuType.CHARACTER then
            --MenuManager.SetActiveMenu(MainMenuType.GAME)
            --base.Cursor.InputDelay = {}
            --MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOOK_PAGE_TURN_12)
        end
        if Input.IsActionPressed(ButtonAction.ACTION_MENULEFT, i)
            or Input.IsActionPressed(ButtonAction.ACTION_MENURIGHT, i) then
            base.Cursor.InputDelay[i] = base.Cursor.InputDelay[i] + 1
            if base.Cursor.InputDelay[i] >= base.InputDelay
                and base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum then
                base.Cursor.InputDelay[i] = -base.InputDelay
                if Input.IsActionPressed(ButtonAction.ACTION_MENULEFT, i) then
                    base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum - 1
                    MENU_REIMAGINED.SFXManager:Play(
                        SoundEffect.SOUND_CHARACTER_SELECT_LEFT, Options.SFXVolume)
                elseif Input.IsActionPressed(ButtonAction.ACTION_MENURIGHT, i) then
                    base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + 1
                    MENU_REIMAGINED.SFXManager:Play(
                        SoundEffect.SOUND_CHARACTER_SELECT_RIGHT, Options.SFXVolume)
                end
            end
        elseif base.Cursor and base.Cursor.InputDelay[i] and base.Cursor.InputDelay[i] > -base.InputDelay then
            base.Cursor.InputDelay[i] = -base.InputDelay
        end
        --if prevRes ~= (base.Cursor and base.Cursor.CharSheetNum and (base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum and base.CharMenuSprites.BG:GetAnimation() == "Idle")) then
        --    prevRes = base.Cursor and base.Cursor.CharSheetNum and
        --    (base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum and base.CharMenuSprites.BG:GetAnimation() == "Idle")
        --    print(prevRes)
        --end
        --print("----------------",Input.IsActionTriggered(ButtonAction.ACTION_MENURT, i),base.CharMenuSprites.BG:GetAnimation() == "Idle")
        if base.Cursor and base.Cursor.CharSheetNum and (base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum)
            and base.CharMenuSprites.BG:GetAnimation() == "Idle"
        then
            --print("2#       ",Input.IsActionTriggered(ButtonAction.ACTION_MENURT, i))
            if Input.IsActionTriggered(MenuActions.ACTION_MENURT, i) then
                print("Sweep")
                base:SwapMenu()
            elseif Input.IsActionTriggered(ButtonAction.ACTION_MENUCONFIRM, i) and base.Cursor.NextCharSheetNum == base.Cursor.CharSheetNum then
                print("WeStartRun")
                base:StartRunInMenu()
            end
        else
            --print("3#               ",Input.IsActionTriggered(ButtonAction.ACTION_MENURT, i))
        end
    end
end

local seedMenu = {
    Seed = {
        string1 = "",
        string2 = "",
    },
    Cursor = {
        curPos = 0
    },
    TimeDelay = {}
}

function base:SeedMenuControlls()
    for i = 0, 4, 1 do
        --if Input.IsActionTriggered(ButtonAction.ACTION_MENUBACK, i) then
        --MenuManager.NewSetActiveMenu(MainMenuType.CHARACTER)
        --MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOOK_PAGE_TURN_12)
        if Input.IsActionTriggered(ButtonAction.ACTION_MENUCONFIRM, i) or Input.IsActionTriggered(ButtonAction.ACTION_MENUBACK, i) then
            local stringSeed = seedMenu.Seed.string2:len() > 0 and seedMenu.Seed.string1 .. " " .. seedMenu.Seed.string2 or
                seedMenu.Seed.string1
            if Seeds.IsSpecialSeed(stringSeed) or Seeds.IsStringValidSeed(stringSeed) or stringSeed:len() == 0 then
                MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOOK_PAGE_TURN_12)
            else
                seedMenu.Seed.string1 = ""
                seedMenu.Seed.string2 = ""
                MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOSS2INTRO_ERRORBUZZ)
            end
            MenuManager.NewSetActiveMenu(MainMenuType.CHARACTER)
        elseif Input.IsButtonTriggered(Keyboard.KEY_BACKSPACE, i) and seedMenu.Cursor.curPos > 0 then
            if seedMenu.Cursor.curPos > 4 then
                seedMenu.Seed.string2 = seedMenu.Seed.string2:sub(1, -2)
            else
                seedMenu.Seed.string1 = seedMenu.Seed.string1:sub(1, -2)
            end
        end
        if not seedMenu.TimeDelay[i] then
            seedMenu.TimeDelay[i] = base.InputDelay
        end
        if Input.IsButtonPressed(Keyboard.KEY_BACKSPACE, i) then
            seedMenu.TimeDelay[i] = seedMenu.TimeDelay[i] + 1
            if seedMenu.TimeDelay[i] >= base.InputDelay
                and seedMenu.Cursor.curPos > 0 then
                if seedMenu.Cursor.curPos > 4 then
                    seedMenu.Seed.string2 = seedMenu.Seed.string2:sub(1, -2)
                else
                    seedMenu.Seed.string1 = seedMenu.Seed.string1:sub(1, -2)
                end
                seedMenu.TimeDelay[i] = -base.InputDelay
            end
        elseif seedMenu.TimeDelay[i] > -base.InputDelay then
            seedMenu.TimeDelay[i] = -base.InputDelay
        end
    end
    for _, keyValue in pairs(MENU_REIMAGINED.CORE.HELPER:KeyboardToChar()) do
        if keyValue.Value:len() == 1 and seedMenu.Cursor.curPos < 8 then
            if keyValue.IsTrigger then
                keyValue.Value = keyValue.Value == "I" and "1" or keyValue.Value == "O" and "0" or
                    keyValue.Value == "U" and "V" or keyValue.Value == "5" and "" or keyValue.Value
                if seedMenu.Cursor.curPos > 3 then
                    seedMenu.Seed.string2 = seedMenu.Seed.string2 .. keyValue.Value
                else
                    seedMenu.Seed.string1 = seedMenu.Seed.string1 .. keyValue.Value
                end
            else
            end
        end
    end
end

function base:RenderSeedMenu()
    local posMenu = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.SeedMenuText)
    local posWidget = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.SeedWidgetText)
    local scale = base.VectorTable.SeedMenuScale
    seedMenu.Cursor.curPos = (seedMenu.Seed.string1 .. seedMenu.Seed.string2):len()
    --MENU_REIMAGINED.Font.Meat16:DrawString(seedMenu.Seed.string1,posMenu.X,posMenu.Y,KColor(0.212, 0.184, 0.176, 1))
    MENU_REIMAGINED.Font.Meat16:DrawStringScaled(seedMenu.Seed.string1, posMenu.X, posMenu.Y,
        scale.X, scale.Y, KColor(0.212, 0.184, 0.176, 1))
    MENU_REIMAGINED.Font.Meat16:DrawStringScaled(seedMenu.Seed.string2, posMenu.X, posMenu.Y + 25,
        scale.X, scale.Y, KColor(0.212, 0.184, 0.176, 1))
    if seedMenu.Cursor.curPos > 0 then
        MENU_REIMAGINED.Font.Meat16:DrawStringScaled(seedMenu.Seed.string1, posWidget.X, posWidget.Y, 1, 1,
            KColor(0.212, 0.184, 0.176, 1))
        MENU_REIMAGINED.Font.Meat16:DrawStringScaled(seedMenu.Seed.string2, posWidget.X, posWidget.Y + 18, 1, 1,
            KColor(0.212, 0.184, 0.176, 1))
    end
end

function base:SwapMenu()
    print("swap")
    local FirstVal = nil
    local IsNext = false
    for k, v in pairs(base.CharacterMenuTypes) do
        --print(k, v)
        if not FirstVal then FirstVal = v end
        if IsNext then
            IsNext = false
            --print("k", v)
            base.Cursor.NextMenuType = v
            break
        end
        if base.Cursor.NextMenuType == v then
            IsNext = true
        end

        if base.debug then print(IsNext) end
    end
    if IsNext then
        base.Cursor.NextMenuType = FirstVal
    end
    if base.Cursor.NextMenuType == "Normal" then
        MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_MENU_FLIP_LIGHT, Options.SFXVolume)
    elseif base.Cursor.NextMenuType == "Tainted" then
        MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_MENU_FLIP_DARK, Options.SFXVolume)
    else
        local sound = Isaac.GetSoundIdByName("MENU_FLIP_" .. base.Cursor.NextMenuType) >= 0
            and Isaac.GetSoundIdByName("MENU_FLIP_" .. base.Cursor.NextMenuType) or SoundEffect.SOUND_MENU_FLIP_DARK
        MENU_REIMAGINED.SFXManager:Play(sound, Options.SFXVolume)
    end
    base.CharMenuSprites.BG:Play("SwapOut", true)
end

function base:RenderCharacterMenu()
    if MENU_REIMAGINED.debug then return end
    time = time + 1

    --Yeets all previous menu

    CharacterMenu.GetBGSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetBigCharPageSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetWinStreakPageSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetGreedDecoSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetCharacterPortraitSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetDifficultyOverlaySprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetSeedPageSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetTaintedBGDecoSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetDifficultyPageSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu:GetPageSwapWidgetSprite().Offset = base.VectorTable.Yeeet
    CharacterMenu.GetEastereggPageSprite().Offset = base.VectorTable.Yeeet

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
    if base.CharMenuSprites.BG:IsEventTriggered("Sound") then
        if base.CharMenuSprites.BG:GetAnimation() == "SwapOut" then
            MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_PAPER_OUT, Options.SFXVolume)
        elseif base.CharMenuSprites.BG:GetAnimation() == "SwapIn" then
            MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_PAPER_IN, Options.SFXVolume)
        end
    end

    if base.CharMenuSprites.BG:IsFinished("SwapOut") then
        base.Cursor.MenuType = base.Cursor.NextMenuType
        base.CharMenuSprites.BG:ReplaceSpritesheet(3,
            base.Cursor.BGSpriteSheet[base.Cursor.MenuType], true)
        base.CharMenuSprites.BG:Play("SwapIn", true)
        base.CharMenuSprites.SheetBG:ReplaceSpritesheet(0,
            base.Cursor.BGSpriteSheet[base.Cursor.MenuType], true)

        if base.Cursor.MenuType == base.CharacterMenuTypes[1] then
            base.CharMenuSprites.BloodMark = Sprite("gfx/ui/main menu/charactermenu.anm2")
            base.CharMenuSprites.BloodMark:Play("BloodStain", true)
            base.CharMenuSprites.BloodMark.Color = base.BloodMarkColor
        elseif base.Cursor.MenuType == base.CharacterMenuTypes[2] then
            base.CharMenuSprites.BloodMark = Sprite("gfx/ui/main menu/charactermenualt.anm2")
            base.CharMenuSprites.BloodMark:Play("BloodStain", true)
            base.CharMenuSprites.BloodMark.Color = base.BloodMarkColor
        else
            local bloodMark = base.BGMenuSprites[base.Cursor.MenuType] and
                base.BGMenuSprites[base.Cursor.MenuType].Blood or "gfx/ui/main menu/charactermenualt.anm2"
            if base.CharMenuSprites.BloodMark:GetFilename() ~= bloodMark then
                base.CharMenuSprites.BloodMark = Sprite(bloodMark, true)
                if base.CharMenuSprites.BloodMark:GetAnimationData("BloodStain") then
                    base.CharMenuSprites.BloodMark:Play("BloodStain", true)
                    base.CharMenuSprites.BloodMark.Color = base.BloodMarkColor
                else
                    base.CharMenuSprites.BloodMark:Play(base.CharMenuSprites.BloodMark:GetDefaultAnimationName(), true)
                    base.CharMenuSprites.BloodMark.Color = base.BloodMarkColor
                end
            end
        end
    elseif base.CharMenuSprites.BG:IsFinished("SwapIn") then
        base.CharMenuSprites.BG:Play(base.CharMenuSprites.BG:GetDefaultAnimationName())
    end

    base.CharMenuSprites.Paper:SetFrame(base.CharMenuSprites.BG:GetAnimation(),
        base.CharMenuSprites.BG:GetFrame())
    base.CharMenuSprites.Pin:SetFrame(base.CharMenuSprites.BigCharSprite:GetAnimation(),
        base.CharMenuSprites.BigCharSprite:GetFrame())
    if base.Cursor.MenuType == base.CharacterMenuTypes[1] or base.Cursor.MenuType == base.CharacterMenuTypes[2] then
        if base.CharMenuSprites.Face:GetLayer(0):GetDefaultSpritesheetPath() ~= base.CharMenuSprites.Face:GetLayer(0):GetSpritesheetPath() then
            base.CharMenuSprites.Face:ReplaceSpritesheet(0,
                base.CharMenuSprites.Face:GetLayer(0):GetDefaultSpritesheetPath(), true)
        end
    end
    if base.Cursor.MenuType == base.CharacterMenuTypes[1] then
        base.CharMenuSprites.Face:Play("Face0", true)
    elseif base.Cursor.MenuType == base.CharacterMenuTypes[2] then
        base.CharMenuSprites.Face:Play("Face1", true)
    else
        base.CharMenuSprites.Face:Play("Face0", true)
        local face = base.BGMenuSprites[base.Cursor.MenuType] and
            base.BGMenuSprites[base.Cursor.MenuType].Face or
            base.CharMenuSprites.Face:GetLayer(0):GetDefaultSpritesheetPath()
        if base.CharMenuSprites.Face:GetLayer(0):GetSpritesheetPath() ~= face then
            base.CharMenuSprites.Face:ReplaceSpritesheet(0,
                face, true)
        end
    end

    --Copies layerStates into the menu, tint and stuff like scale. etc.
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
    base.CharMenuSprites.White:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.Marks))

    --The face in the BG when swapping character menu types
    base.CharMenuSprites.Face:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.BigCharSprite))

    --BG layer, this is the paper that stays when you change type to tainteds, or etc.
    base.CharMenuSprites.Paper:GetLayer(0):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.Paper:GetLayer(2):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(3):SetVisible(false)
    base.CharMenuSprites.Paper:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.Paper:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.BigCharSprite))


    --BG, the actual poop and drawings
    base.CharMenuSprites.BG:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(1):SetVisible(false)
    base.CharMenuSprites.BG:GetLayer(2):SetVisible(false)
    base.CharMenuSprites.BG:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.BG:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.BigCharSprite))
    base.CharMenuSprites.BG:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.BG:GetLayer(4):SetVisible(true)

    if base.CharMenuSprites.BGExtra:GetFilename() ~=
        base.Cursor.BGExtra[base.Cursor.MenuType] then
        if base.CharMenuSprites.BGExtra:IsFinished("Disappear") or base.CharMenuSprites.BGExtra:GetAnimation():len() <= 0 then
            base.CharMenuSprites.BGExtra = Sprite(base.Cursor.BGExtra[base.Cursor.MenuType], true)
            base.CharMenuSprites.BGExtra:Play("Appear", true)
        elseif base.CharMenuSprites.BGExtra:GetAnimation():len() > 0 and base.CharMenuSprites.BGExtra:IsFinished() then
            base.CharMenuSprites.BGExtra:Play("Disappear", true)
        end
    else
        if base.CharMenuSprites.BGExtra:IsFinished("Appear") then
            base.CharMenuSprites.BGExtra:Play("Idle", true)
        end
    end
    if base.CharMenuSprites.BGExtra and not base.CharMenuSprites.BGExtra:IsFinished("Disappear") and base.CharMenuSprites.BGExtra:GetAnimation():len() > 0 then
        base.CharMenuSprites.BGExtra:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.BigCharSprite))
        if time % 2 or base.Random.IsPlaying then
            base.CharMenuSprites.BGExtra:Update()
        end
    end

    if CharacterMenu.GetDifficulty() == 2 or CharacterMenu.GetDifficulty() == 3 then
        base.CharMenuSprites.GreedMark:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.BigCharSprite))
    end





    --If not changing states (tainted or opening the menu) rendesr the carrousell
    base:RenderCharacterCarousel(base.Cursor)

    if seedMenu.Cursor.curPos > 0 then
        base.CharMenuSprites.Seeds:RenderLayer(0, Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.SeedWidgetPos))
    else
        base.CharMenuSprites.Seeds:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.SeedWidgetPos))
    end
    base.CharMenuSprites.Swap:SetFrame(CharacterMenu.GetPageSwapWidgetSprite():GetAnimation(),
        CharacterMenu.GetPageSwapWidgetSprite():GetFrame())
    base.CharMenuSprites.Swap:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.Swap))
    base.CharMenuSprites.SpecialSeeds:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.EasterEggs))
    base.CharMenuSprites.SpecialSeeds:SetFrame(CharacterMenu.GetEastereggPageSprite():GetAnimation(),
        CharacterMenu.GetPageSwapWidgetSprite():GetFrame())

    base.CharMenuSprites.Pin:GetLayer(0):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(1):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(3):SetVisible(false)
    base.CharMenuSprites.Pin:GetLayer(4):SetVisible(false)
    base.CharMenuSprites.Pin:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.BigCharSprite))
    base.CharMenuSprites.Pin:GetLayer(0):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(1):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(2):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(3):SetVisible(true)
    base.CharMenuSprites.Pin:GetLayer(4):SetVisible(true)

    if base.CharMenuSprites.BG:GetAnimation() == "Idle" then

    end
    base:RenderMarks()
    --if not base.Random.IsPlaying then
    --
    --end
    base.CharMenuSprites.Difficulty:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.Difficulty))


    base.CharMenuSprites.Streak:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.Streak))
    --end
    local streakVal = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.NEGATIVE_STREAK_COUNTER) > 0 and
        "-" .. Isaac.GetPersistentGameData():GetEventCounter(EventCounter.NEGATIVE_STREAK_COUNTER)
        or Isaac.GetPersistentGameData():GetEventCounter(EventCounter.STREAK_COUNTER) > 0 and
        Isaac.GetPersistentGameData():GetEventCounter(EventCounter.STREAK_COUNTER) or "0"
    local streakValPos = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.NumStreak) +
        Vector(streakVal:len() * 8, 0)
    local streakScale = base.streakScale or 1
    MENU_REIMAGINED.Font.Meat12:DrawStringScaledUTF8(streakVal, streakValPos.X, streakValPos.Y, streakScale, streakScale,
        KColor(0.212, 0.184, 0.176, 1), nil, true)
    base:RandomRender()
    --We advance the sprites animations
    if time % 2 == 0 or base.Random.IsPlaying and time % 1 == 0 then
        base.CharMenuSprites.BG:Update()
    end
end

local prevNextId, prevMenuType
function base:RenderMarks()
    local marksSprite = base.CharMenuSprites.Marks
    local n = base.Cursor.NextCharSheetNum > #base.Index[base.Cursor.MenuType] and 1 or
        base.Cursor.NextCharSheetNum <= 0 and #base.Index[base.Cursor.MenuType] or base.Cursor.NextCharSheetNum

    if prevNextId ~= n or prevMenuType ~= base.Cursor.MenuType then
        print(n, prevMenuType, base.Cursor.MenuType, base.Index[base.Cursor.MenuType][n].Id)
        prevNextId = n
        prevMenuType = base.Cursor.MenuType == base.Cursor.NextMenuType and base.Cursor.MenuType or prevMenuType
    end

    --print(base.Index[base.Cursor.MenuType],base.Index[base.Cursor.MenuType][n],base.Index[base.Cursor.MenuType][n].Name)

    local markToSpriteLayer = {
        ["MomsHeart"] = "Heart",
        ["Isaac"] = "Cross",
        ["Satan"] = "UpsideDownCross",
        ["BossRush"] = "Star",
        ["BlueBaby"] = "Polaroid",
        ["Lamb"] = "Negative",
        ["MegaSatan"] = "MegaSatan",
        --["UltraGreed"] = "Greed",     Greedier Fix done
        ["Hush"] = "Hush",
        ["UltraGreedier"] = "Greed",
        --["Delirium"] = "Paper",       We render it first
        ["Mother"] = "Knife",
        ["Beast"] = "DadsNote"
    }
    prevNextId = base.CarouselIndex[#base.CarouselIndex] and base.CarouselIndex[#base.CarouselIndex].id or prevNextId
    local playerId = base.Index[base.Cursor.MenuType][n].Id     --base.Index[base.Cursor.MenuType][prevNextId].Id
    ---@cast playerId PlayerType
    if playerId then
        local playerMarks = Isaac.GetCompletionMarks(playerId)

        --render the marks paper first
        for id, layer in pairs(marksSprite:GetAllLayers()) do
            if layer:GetName() == "Paper" then
                layer:SetVisible(true)
                --print(layer:GetSpritesheetPath())
            else
                layer:SetVisible(false)
            end
            local paperDifficulty = Isaac.GetCompletionMark(playerId, CompletionType.DELIRIUM)
            local paperFrame = base.Index[base.Cursor.MenuType][prevNextId].MenuType ~=
                "Normal"
                and 3 + paperDifficulty or paperDifficulty
            --print(paperFrame,paperDifficulty)
            marksSprite:SetFrame(paperFrame)
        end

        marksSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.Marks))
        for mark, difficulty in pairs(playerMarks) do
            if markToSpriteLayer[mark] then
                if mark == "UltraGreedier" then
                    difficulty = Isaac.GetCompletionMark(playerId, CompletionType.ULTRA_GREEDIER) == 2 and
                        Isaac.GetCompletionMark(playerId, CompletionType.ULTRA_GREEDIER) or
                        Isaac.GetCompletionMark(playerId, CompletionType.ULTRA_GREED)
                end
                marksSprite:SetFrame(difficulty)

                for id, layer in pairs(marksSprite:GetAllLayers()) do
                    if layer:GetName() == markToSpriteLayer[mark] then
                        layer:SetVisible(true)
                    else
                        layer:SetVisible(false)
                    end
                end
                marksSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
                    base.VectorTable.Marks))
            end
        end
    end
end

function base:Test()
    ---@type table<string,table<string,NewCharacterSheet>>
    local characterMenuTable = {}
    characterMenuTable.Normal = {
        ["TEST"] = {
            ["#TAGS"] = { "IGNORE" },
            Name = "test",
            CharacterSprite = CharacterMenu:GetCharacterPortraitSprite(),
            IsUnlocked = function(self)
                return 1
            end,
            MenuType = "Test" --"1"|"0"
        }

    }
    characterMenuTable.Tainted = {
        Eden = {
            CharacterSprite = Sprite("gfx/ui/main menu/MenuReimagined/Tainted_Eden.anm2", true)
        }
    }
    characterMenuTable.Tainted.Eden.CharacterSprite:Play(
        characterMenuTable.Tainted.Eden.CharacterSprite:GetDefaultAnimationName(), true)
    --print("CHaracterTest")
    return characterMenuTable
end

MENU_REIMAGINED:AddCallback("MenuReimagined_GetCharacterMenu", base.Test)

function base:OnSaveslotLoad(slot, isSelected, rawSlot)
    if isSelected and not Isaac.IsInGame() then
        base.IsInit = false
        base.IsLoaded = false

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
            ["#TAGS"] = { "IGNORE" }
        },
    }
    characterMenuTable.Tarnished = {
        ---@diagnostic disable-next-line:assign-type-mismatch
        ["BGSpriteSheet"] = "gfx/ui/main menu/MenuReimagined/poster alt.png",
        ["BGExtra"] = "gfx/ui/main menu/MenuReimagined/CustomBgExtra.anm2",
        ["[TECHNICAL] C-Side Detect"] = {
            ---@diagnostic disable-next-line: assign-type-mismatch
            CharacterSprite = Sprite("gfx/ui/main menu/MenuReimagined/OOIIA.anm2", true),
            --SheetSprite = , --"gfx/ui/main menu/charactermenu.anm2", true),
            Id = Isaac.GetPlayerTypeByName("[TECHNICAL] C-Side Detect"),
            IsUnlocked = function()
                return 1
            end,
            MenuType = "Tarnished",
            --Face = path to face.png
        }
    }
    characterMenuTable.Tarnished["[TECHNICAL] C-Side Detect"].CharacterSprite:Play(characterMenuTable.Tarnished
        ["[TECHNICAL] C-Side Detect"].CharacterSprite:GetDefaultAnimation())
    return characterMenuTable
end

MENU_REIMAGINED:AddCallback("MenuReimagined_GetCharacterMenu", base.Epiphany)

---@param cursor Cursor
function base:RenderCharacterCarousel(cursor)
    local sign = cursor.CharSheetNum - cursor.NextCharSheetNum
    if not base.Index[cursor.MenuType] and true then
        return
    end
    local renderBG = false
    if base.CharMenuSprites.BG:GetAnimation() == base.CharMenuSprites.BG:GetDefaultAnimationName()
        or base.CharMenuSprites.BG:IsFinished("SwapIn") then
        renderBG = true
    end



    if not renderBG and time % 2 == 0 then
        --print(base.CharMenuSprites.BG:GetAnimation(), base.CharMenuSprites.BG:GetFrame())
        --print(base[base.CharMenuSprites.BG:GetAnimation()].Size[base.CharMenuSprites.BG:GetFrame()])
        --print(base[base.CharMenuSprites.BG:GetAnimation()].Position[base.CharMenuSprites.BG:GetFrame()])
    end

    --if true then print(base.Index,base.Index[cursor.MenuType],cursor.MenuType) end
    local GetIndex = function()
        local tab = {}
        for i, v in pairs(base.Index[cursor.MenuType]) do
            local insert = {
                id = i
            }
            table.insert(tab, insert)
        end
        return tab
    end
    ---@type table<number,number>
    local numIndex = GetIndex()
    local nextCarrousel = MENU_REIMAGINED.CORE.HELPER:OldOrganizeTable(numIndex,
        cursor.CharSheetNum, base.CarouselAngle)
    if #nextCarrousel ~= #base.CarouselIndex then
        --print(base.Cursor.MenuType, #nextCarrousel, #base.CarouselIndex)
    end
    if #nextCarrousel < #base.CarouselIndex then
        --if base.debug then print(#nextCarrousel, #base.CarouselIndex) end
        cursor.CharSheetNum = cursor.CharSheetNum == #base.CarouselIndex and #nextCarrousel
            or cursor.CharSheetNum > #nextCarrousel and 1 or cursor.CharSheetNum
        cursor.NextCharSheetNum = cursor.CharSheetNum
    end

    local curId = cursor.NextCharSheetNum

    if curId > #nextCarrousel then
        curId = 1
    elseif curId <= 0 then
        curId = #nextCarrousel
    elseif cursor.CharSheetNum > #nextCarrousel then
        cursor.CharSheetNum = #nextCarrousel - 1
    end
    if cursor.CharSheetNum == cursor.NextCharSheetNum then
        cursor.NextCharSheetNum = curId
    end

    --cursor.NextCharSheetNum = curId
    base.CarouselIndex = nextCarrousel

    local curIndex = #base.CarouselIndex
    local isUnlocked = false
    if base.Index[cursor.MenuType][curId].IsUnlocked() == 1 then isUnlocked = true end
    --if base.Index[cursor.MenuType][base.CarouselIndex[curIndex]].IsUnlocked() == 1 then isUnlocked = true end
    base.Index[cursor.MenuType][curId].SheetSprite.Scale = Vector.One
    base.CharMenuSprites.BloodMark.Scale = Vector.One
    if base.Index[cursor.MenuType][curId].SheetSprite:GetLayer("Background") == nil then
        if renderBG then
            base.CharMenuSprites.SheetBG:Render(Isaac.WorldToMenuPosition(
                MainMenuType.CHARACTER,
                base.VectorTable.BigCharSprite))
        end
        --for k, layer in pairs(base.Index[cursor.MenuType][curId].SheetSprite:GetAllLayers()) do
        --    if layer:GetLayerID() <= 3 then
        --        layer:SetVisible(false)
        --    else
        --        if layer:GetLayerID() == 16 then
        --            layer:SetVisible(not isUnlocked)
        --        else
        --            layer:SetVisible(isUnlocked)
        --        end
        --    end
        --end
    else
        if renderBG then
            ---@param k number
            ---@param layer LayerState
            for k, layer in pairs(base.Index[cursor.MenuType][curId].SheetSprite:GetAllLayers()) do
                if layer:GetName() == "Background" then
                    layer:SetVisible(true)
                else
                    layer:SetVisible(false)
                end
            end
            base.Index[cursor.MenuType][curId].SheetSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
                base.VectorTable.BigCharSprite))
        end
    end
    --Render the text and stats of current character
    for k, layer in pairs(base.Index[cursor.MenuType][curId].SheetSprite:GetAllLayers()) do
        if layer:GetName() == "Background" then
            layer:SetVisible(false)
        elseif layer:GetLayerID() <= 3 then
            layer:SetVisible(true)
        else
            if layer:GetLayerID() == 16 then
                layer:SetVisible(not isUnlocked)
            else
                layer:SetVisible(isUnlocked)
            end
        end
    end
    local offset = not renderBG and
        base[base.CharMenuSprites.BG:GetAnimation()].Position[base.CharMenuSprites.BG:GetFrame()] or Vector.Zero
    local scale = not renderBG and base[base.CharMenuSprites.BG:GetAnimation()].Size[base.CharMenuSprites.BG:GetFrame()] or
        Vector.One
    local scaleFix = not renderBG and 240 - (scale.X * 240) or 0
    base.Index[cursor.MenuType][curId].SheetSprite.Scale = scale
    base.Index[cursor.MenuType][curId].SheetSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
        base.VectorTable.BigCharSprite + offset + Vector(scaleFix, 0)))

    --Render The Bloodmark
    if CharacterMenu.GetDifficulty() == 1 or CharacterMenu.GetDifficulty() == 3 then
        for _, layer in ipairs(base.CharMenuSprites.BloodMark:GetAllLayers()) do
            layer:GetBlendMode():SetMode(BlendType.OVERLAY)
        end
        base.CharMenuSprites.BloodMark.Scale = scale
        base.CharMenuSprites.BloodMark:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            base.VectorTable.BigCharSprite + offset + Vector(scaleFix, 0)))
    end

    --Eden variants text
    if base.Index[cursor.MenuType][curId].Id == PlayerType.PLAYER_EDEN or
        base.Index[cursor.MenuType][curId].Id == PlayerType.PLAYER_EDEN_B then
        local curEdenTokens = "Eden Tokens: " .. Isaac.GetPersistentGameData():GetEventCounter(EventCounter.EDEN_TOKENS)
        local edenTokenPos = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, base.VectorTable.EdenTokens)
        MENU_REIMAGINED.Font.Meat16:DrawString(curEdenTokens, edenTokenPos.X, edenTokenPos.Y,
            KColor(0.212, 0.184, 0.176, 1))
    end
    for i, v in ipairs(base.CarouselIndex) do
        local id = v.id
        local isUnlocked = false
        if base.Index[cursor.MenuType][id].IsUnlocked() == 1 then isUnlocked = true end

        --Fix For even or odd number of chars
        local CharFixVector = base.VectorTable.CarFix

        local newAngle = v.Angle
        if not newAngle then return end
        local varAngle = 35
        local oddfix
        if (#base.CarouselIndex % 2 == 0) then
            oddfix = -1
            CharFixVector = Vector(-1, 1) * base.VectorTable.CarFix
            newAngle = v.Angle + base.AngleCarousel
        else
            oddfix = 1
            newAngle = v.Angle - base.AngleCarousel
        end
        --[[We need to make same distance on the back, and show more spaced on the front, for that we calculate how much space needs to show
        The game does it like this if 15 chars, show 5 in front, for 19 it shows 7, and going on shows 7 at max (Tested MANUALLY, 4 months cooking this damn algorithm)
        so the characters at the front are]]
        local charsInFront = math.min(7, math.floor(curIndex / 3))
        --and each character is spaced BEFORE algorithm by STEP grades
        local frontAngle = (charsInFront * 360 / curIndex)
        --We modify the spacing on the back IF the character count is superior to 10
        if newAngle < (270 + frontAngle / 2) and newAngle > (270 - frontAngle / 2) and curIndex > 10 then
            --TEST[i] = "FRONT:" .. newAngle
            newAngle = (newAngle - 270) * (180 / frontAngle) + 270 --((newAngle-270) *(360+2*frontAngle)/360)+270
            if cursor.CharSheetNum ~= cursor.NextCharSheetNum then
                --print(i, newAngle, oddfix)
            end
        elseif curIndex > 10 then
            newAngle = 180 - (-(newAngle - (270 - frontAngle / 2)) % 360) * (180 / (360 - frontAngle))
            --TEST[i] = "BACK" .. newAngle
            --newAngle = (newAngle) % 360 -- * 180/(360-((charsInFront + 1)* 360/curIndex))
            if i == 1 then
                --print(newAngle, oddfix)
            end
        end
        local fixAngle = newAngle + varAngle * math.gcos(newAngle)

        local newCircle = Vector(math.gcos(newAngle), math.gsin(newAngle))
        --local newCircle = Vector(math.gcos(fixAngle) * CharacterMenu.GetCharacterWheelWidth() / 2, math.gsin(fixAngle))
        local K = math.max((math.gsin(newAngle) + 2) * 1, 1) --Goes from 1 (front) to 2 (back)
        local frontAngle = base.frontAngle or 1.75
        local r = K * 0.02 * base.ColorFade.X                --K <= frontAngle and K or base.ColorFade.X * K
        local g = K * 0.02 * base.ColorFade.Y                --K <= frontAngle and K or base.ColorFade.Y * K
        local b = K * 0.02 * base.ColorFade.Z                --K <= frontAngle and K or base.ColorFade.Z * K
        --print(i, K)
        base.Index[cursor.MenuType][id].CharacterSprite.Color = Color(K, K, K, 1, r, g, b)
        --base.Index[cursor.MenuType][id].CharacterSprite.Color:SetColorize(r, g, b, K)
        base.Index[cursor.MenuType][id].CharacterSprite.Scale = scale
        if i == 1 and fixAngle ~= base.OldAngle then
            base.OldAngle = fixAngle
        end
        base.Index[cursor.MenuType][id].CharacterSprite.Scale = Vector.One *
            math.min((-(math.gsin(fixAngle) - 1) / 2 * 0.6 + 0.4), 1)
        ---@type CarrouselStatus
        local status
        if cursor.IsUpdateFrame then
            if id == cursor.NextCharSheetNum then
                status = "OnSelect"
            elseif id == cursor.CharSheetNum then
                status = "OnUnselect"
            else
                status = "UnSelected"
            end
        else
            if id == cursor.NextCharSheetNum
                and cursor.NextCharSheetNum ~= cursor.CharSheetNum then
                status = "Selected"
            elseif id == cursor.CharSheetNum
                and cursor.NextCharSheetNum ~= cursor.CharSheetNum then
                status = "UnSelected"
            elseif id == cursor.CharSheetNum
                and cursor.NextCharSheetNum == cursor.CharSheetNum then
                status = "Selected"
            else
                status = "UnSelected"
            end
        end
        local curAnimation = base:GetLocalizedNameFromAnimationName(base.Index[cursor.MenuType][id].CharacterSprite
            :GetAnimation())
        local customAnimation = base.Index[cursor.MenuType][id].CharacterSprite:GetAnimationData(status)
        --Execute CarouselRender Callbacks, args are PlayerType and Portrait Sprite and Status
        local OnCarouselCallbacks = Isaac.GetCallbacks("MenuReimagined_CarouselRender")
        local CarrouselCallbacksOverride = false
        for _, callback in ipairs(OnCarouselCallbacks) do
            CarrouselCallbacksOverride = callback.Function(callback.Mod, base.Index[cursor.MenuType][id].Id,
                base.Index[cursor.MenuType][id].CharacterSprite, status) or CarrouselCallbacksOverride
        end
        --If custom Animation with the current status exists do:
        if customAnimation and customAnimation:GetName() and not CarrouselCallbacksOverride then
            --We force animation change if is OnSelect or OnUnselect
            local force = status == "OnSelect" and true or status == "OnUnselect" and true or false
            if force then
                base.Index[cursor.MenuType][id].CharacterSprite:Play(status, force)
            end
            --If Character Portrait Sprite is a custom one, it checks if it a custom portrait anm2
            if base.Index[cursor.MenuType][id].CharacterSprite:IsFinished()
                and curAnimation ~= base.Index[cursor.MenuType][id].Name then
                --To do for Idle animations here, checks if Idle exists
                if base.Index[cursor.MenuType][id].CharacterSprite:GetAnimationData("Idle")
                    and base.Index[cursor.MenuType][id].CharacterSprite:GetAnimationData("Idle"):GetName() == "Idle"
                    and base.IdleRNG:RandomFloat() < 0.04 then
                    local animations = base.Index[cursor.MenuType][id].CharacterSprite:GetAllAnimationData()
                    local idleTab = {}
                    --Puts in a table all the Idle variants
                    for k, animation in pairs(animations) do
                        local name = animation:GetName()
                        if name:find("Idle") then
                            local index = ""
                            index = name:gsub("Idle", "") and name:gsub("Idle", "") or index
                            table.insert(idleTab, index)
                        end
                    end
                    local idleIndex = "Idle" ..
                        idleTab[base.IdleRNG:PhantomInt(MENU_REIMAGINED.CORE.HELPER:GetTableLength(idleTab)) + 1]

                    base.Index[cursor.MenuType][id].CharacterSprite:Play(idleIndex, true)
                else
                    base.Index[cursor.MenuType][id].CharacterSprite:Play(status, true)
                end
            end
        else
            if isUnlocked then
                base.Index[cursor.MenuType][id].CharacterSprite:SetFrame(0)
            else
                base.Index[cursor.MenuType][id].CharacterSprite:SetFrame(1)
            end
        end




        --If it's a custom sprite, we update it
        if time % 2 == 0 and curAnimation ~= base.Index[cursor.MenuType][id].Name then
            base.Index[cursor.MenuType][id].CharacterSprite:Update()
        end

        --Is not longer update frame
        if cursor.IsUpdateFrame and i == curIndex then
            cursor.IsUpdateFrame = false
        end
        base.Index[cursor.MenuType][id].CharacterSprite:Render(Isaac.WorldToMenuPosition(MainMenuType.CHARACTER,
            (base.VectorTable.Sprite +
                (newCircle * base.VectorTable.Carousel * CharFixVector) * Vector(scale.X, 1)) + offset))
    end
    if cursor.CharSheetNum ~= cursor.NextCharSheetNum then
        base.AngleCarousel = base.AngleCarousel +
            (360 / curIndex / (base.InputDelay)) * sign
    end
    if math.abs(base.AngleCarousel) >= 360 / curIndex then
        base.AngleCarousel = 0
        for i = 0, 4, 1 do
            cursor.InputDelay[i] = 0
        end
        if cursor.NextCharSheetNum == 0 then cursor.NextCharSheetNum = curIndex end
        if cursor.NextCharSheetNum > curIndex then cursor.NextCharSheetNum = 1 end
        cursor.CharSheetNum = cursor.NextCharSheetNum
    end
    --Custom Callback to run menu code, with PlayerType as argument
    local customMenuCodeCallbacks = Isaac.GetCallbacks("MenuReimagined_MenuCode")
    for _, callback in ipairs(customMenuCodeCallbacks) do
        callback.Function(callback.Mod, base.Index[cursor.MenuType][base.CarouselIndex[curIndex].id].Id)
    end
end

---@param isRandomMenuType? boolean
function base:RandomSelect(isRandomMenuType)
    local rng = base.RandomRNG
    local menuType = base.CharacterMenuTypes[rng:RandomInt(#base.CharacterMenuTypes) + 1]
    menuType = isRandomMenuType and menuType or base.Cursor.MenuType
    local char =
        rng:PhantomInt(MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.Index[menuType]) - 1) + 1
    local sign = rng:PhantomInt(2) * 2 - 1
    local charLoops = math.max(1, math.floor(18 / MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.Index[menuType]))) *
        MENU_REIMAGINED.CORE.HELPER:GetTableLength(base.Index[menuType])
    local menuLoops = isRandomMenuType and math.max(2, math.floor(6 / #base.CharacterMenuTypes)) *
        #base.CharacterMenuTypes or 0
    base.Random = {
        MenuType = menuType,
        Sign = sign,
        Character = char,
        IsPlaying = true,
        CharLoops = charLoops,
        MenuLoops = menuLoops
    }
end

function base:RandomRender()
    if not base.Random.IsPlaying then return end
    if (base.Cursor.CharSheetNum == base.Cursor.NextCharSheetNum)
        and base.CharMenuSprites.BG:GetAnimation() == "Idle" then
        if base.Random.MenuLoops > 0 then
            base:SwapMenu()
            base.Random.MenuLoops = base.Random.MenuLoops - 1
        elseif base.Random.MenuLoops == 0 and base.Cursor.MenuType ~= base.Random.MenuType then
            base:SwapMenu()
        elseif base.Random.CharLoops > 0 then
            base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + base.Random.Sign
            local sound = base.Random.Sign > 0 and SoundEffect.SOUND_CHARACTER_SELECT_RIGHT or
                SoundEffect.SOUND_CHARACTER_SELECT_LEFT
            MENU_REIMAGINED.SFXManager:Play(sound, Options.SFXVolume)
            base.Cursor.IsUpdateFrame = true
            base.Random.CharLoops = base.Random.CharLoops - 1
        elseif base.Random.CharLoops == 0 and base.Index and base.Index[base.Cursor.MenuType][base.Cursor.NextCharSheetNum].Id ~= base.Index[base.Cursor.MenuType][base.Random.Character].Id then
            base.Cursor.NextCharSheetNum = base.Cursor.NextCharSheetNum + base.Random.Sign
            local sound = base.Random.Sign > 0 and SoundEffect.SOUND_CHARACTER_SELECT_RIGHT or
                SoundEffect.SOUND_CHARACTER_SELECT_LEFT
            MENU_REIMAGINED.SFXManager:Play(sound, Options.SFXVolume)
            --print("start run as ",base.Random.Character)
        else
            base:StartRunInMenu()
            base.Random.IsPlaying = false
        end
    end
end

local ImageRng = RNG(MENU_REIMAGINED.DEFAULT_RNG:GetSeed())
function base:StartRunInMenu()
    local seed = nil                           --GetSeed here
    local challenge = Challenge.CHALLENGE_NULL --Table of seeds/eggs selected
    local randomNum = ImageRng:RandomInt(56) + 1
    --local seed = menu_reimagined:GetCurrentSeedInput()
    --Isaac.PlayCutscene(CUTSCENE, )
    if not base.Index[base.Cursor.MenuType][base.Cursor.CharSheetNum].Id then
        base:RandomSelect(true)
        return
    elseif base.Index[base.Cursor.MenuType][base.Cursor.CharSheetNum]["#TAGS"] then
        for k, class in pairs(base.Index[base.Cursor.MenuType][base.Cursor.CharSheetNum]["#TAGS"]) do
            ---@cast class CharacterTags
            if class == "EDENVARIANT" then
                if Isaac.GetPersistentGameData():GetEventCounter(EventCounter.EDEN_TOKENS) <= 0 then
                    MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOSS2INTRO_ERRORBUZZ, Options.SFXVolume)
                    return
                else
                    Isaac.GetPersistentGameData():IncreaseEventCounter(EventCounter.EDEN_TOKENS, -1)
                end
            end
        end
    end
    if not (base.Index[base.Cursor.MenuType][base.Cursor.CharSheetNum].IsUnlocked() == 1) then
        MENU_REIMAGINED.SFXManager:Play(SoundEffect.SOUND_BOSS2INTRO_ERRORBUZZ, Options.SFXVolume)
        return
    end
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
    local seed = seedMenu.Seed.string1 .. " " .. seedMenu.Seed.string2
    if Isaac.IsInGame() then
        MENU_REIMAGINED.Game.TimeCounter = 0
        if seedMenu.Cursor.curPos > 0 then
            if Seeds.IsSpecialSeed(seed) then
                MENU_REIMAGINED.Game:GetSeeds():AddSeedEffect(SeedEffect.SEED_KIDS_MODE)
            elseif Seeds.IsSpecialSeed(seed) then
                MENU_REIMAGINED.Game:GetSeeds():AddSeedEffect(Seeds.GetSeedEffect(seed))
            end
            seedMenu.Seed.string1 = ""
            seedMenu.Seed.string2 = ""
        end
    else
        if startImages.State.CurFrame == startImages.State.MaxFrame - 6 then
            if Seeds.IsStringValidSeed(seed) then
                local numSeed = Seeds.String2Seed(seed)
                Isaac.StartNewGame(base.Index[base.Cursor.MenuType][base.CarouselIndex[#base.CarouselIndex].id].Id, nil,
                    CharacterMenu.GetDifficulty(), numSeed)
            elseif Seeds.IsSpecialSeed(seed) then
                Isaac.StartNewGame(base.Index[base.Cursor.MenuType][base.CarouselIndex[#base.CarouselIndex].id].Id, nil,
                    CharacterMenu.GetDifficulty())
            else
                Isaac.StartNewGame(base.Index[base.Cursor.MenuType][base.CarouselIndex[#base.CarouselIndex].id].Id, nil,
                    CharacterMenu.GetDifficulty())
            end


            MENU_REIMAGINED.Game:GetSeeds():AddSeedEffect(SeedEffect.SEED_KIDS_MODE)
            base.IsInit = false
            base.IsLoaded = false
        end
    end
    if startImages.State.CurFrame >= startImages.State.MaxFrame then
        startImages.State.IsPlaying = false
        startImages.State.CurFrame = 0
    end

    --###   TO DO: Fix the sprites decolouring when further away from the selected character.

    local color = Color(1, 1, 1, math.min(1, startImages.State.CurFrame / (startImages.State.MaxFrame // 4)))
    MENU_REIMAGINED.CORE.HELPER:RenderImage("gfx/black.png", Vector(250, 250),
        Vector(math.floor(Isaac.GetScreenWidth() / 2),
            math.floor(Isaac.GetScreenHeight() / 2)), 10, color) ---2*Vector(250,250)*3/4*scale
    MENU_REIMAGINED.CORE.HELPER:RenderImage(curImage, startImages.State.Size,
        Vector(math.floor(Isaac.GetScreenWidth() / 2),
            math.floor(Isaac.GetScreenHeight() / 2)), 1, color) -- - startImages.State.Size * 3 / 4
    startImages.State.CurFrame = startImages.State.CurFrame + 1
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_RENDER, base.RenderStartImages)
MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_MAIN_MENU_RENDER, CallbackPriority.LATE, base.RenderStartImages)

function base:TestMenuCode(id)
    if id == PlayerType.PLAYER_CAIN then
        local tokens = Isaac.GetPersistentGameData():GetEventCounter(EventCounter.EDEN_TOKENS) .. " Tokens"
        local mouse = Isaac.WorldToScreen(Input.GetMousePosition(true))
        local a = Isaac.WorldToMenuPosition(MainMenuType.CHARACTER, Vector.Zero)

        MENU_REIMAGINED.Font.Meat16:DrawString(tokens, mouse.X, mouse.Y,
            KColor(0.212, 0.184, 0.176, 1))
    end
end

MENU_REIMAGINED:AddCallback("MenuReimagined_MenuCode", base.TestMenuCode)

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

MENU_REIMAGINED.Game.Challenge = Isaac.GetChallengeIdByName("[MENU_REIMAGINED] Disable Achievements")
