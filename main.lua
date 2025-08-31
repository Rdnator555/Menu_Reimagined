if not REPENTOGON then return end

---@class ModReference
---@field __SAVEMANAGER_UNIQUE_KEY string
_G.MENU_REIMAGINED = RegisterMod("MENU_REIMAGINED: Volume 1", 1)

MENU_REIMAGINED.debug = false
local debug = MENU_REIMAGINED.debug
MENU_REIMAGINED.Game = Game()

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

---@return number
function MENU_REIMAGINED:GetCurrentFrame()
    if Isaac.IsInGame() then
        return MENU_REIMAGINED.Game:GetFrameCount()
    else
        return -1
    end
end

function MENU_REIMAGINED:GetSeconds()
    return math.floor(MENU_REIMAGINED:GetCurrentFrame() / 30)
end

function MENU_REIMAGINED:GetTimeInSeconds()
    return MENU_REIMAGINED:GetCurrentFrame() / 30
end

MENU_REIMAGINED.Room = function() return MENU_REIMAGINED.Game:GetRoom() end
MENU_REIMAGINED.Level = function() return MENU_REIMAGINED.Game:GetLevel() end
MENU_REIMAGINED.ItemConfig = Isaac.GetItemConfig()
MENU_REIMAGINED.SFXManager = SFXManager()
MENU_REIMAGINED.Font = {
    Terminus = Font(),
    Tempest = Font(),
    Meat10 = Font(),
    Meat12 = Font(),
    Meat16 = Font()
}
MENU_REIMAGINED.Font.Terminus:Load("font/terminus.fnt")
MENU_REIMAGINED.Font.Tempest:Load("font/pftempestasevencondensed.fnt")
MENU_REIMAGINED.Font.Meat10:Load("font/teammeatfont10.fnt")
MENU_REIMAGINED.Font.Meat12:Load("font/teammeatfont12.fnt")
MENU_REIMAGINED.Font.Meat16:Load("font/teammeatfont16bold.fnt")

MENU_REIMAGINED.DEFAULT_RNG = RNG(math.floor(os.clock()))
MENU_REIMAGINED.HELPER = include("src_MENU_REIMAGINED.core.helper")

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function()
    --MENU_REIMAGINED.DEFAULT_RNG:SetSeed(MENU_REIMAGINED.Game:GetSeeds():GetStartSeed())
end)



--- Recursively imports all modules from a given structure and makes them global if specified.
--- Also groups them into a specified global name if provided.
---@param tree table The structure containing module paths and branches.
---@param path string The current path for module inclusion.
---@param global string|table? An optional table to store global modules.
local function treeInclude(tree, path, global)
    if debug then print("Initializing to", path) end
    if global and type(global) == "string" then
        print("Including everything into ",global)
        global = _G[global]
    end
    for branch, file in pairs(tree) do
        ---@type boolean, string|integer
        local wasLoaded, errorCode = true, 0
        if type(file) == "table" then
            -- If the current file is a table, recursively include its branches.
            if debug then print("Including the branch: " .. path .. "." .. branch) end
            treeInclude(file, path .. "." .. branch, global)
        elseif type(file) == "string" then
            -- If the current file is a string, attempt to include it.
            if type(branch) == "number" then
                if debug then print("Including the branch: " .. path .. "." .. file) end
                wasLoaded, errorCode = pcall(include, path .. "." .. file)
            elseif type(branch) == "string" then
                if branch == "#GLOBAL_NAME" then
                    -- Handle special case for global name.
                    if debug then print("Global name detected: " .. file) end
                else
                    if debug then print("Including the branch: " .. path .. "." .. file) end
                    if debug then print("Current branch: " .. branch) end

                    -- Check for nested global grouping.
                    if tree["#GLOBAL_NAME"] and global then
                        print("Nested group detected, name: ", tree["#GLOBAL_NAME"].."."..branch)
                        if not global[tree["#GLOBAL_NAME"]] then
                            global[tree["#GLOBAL_NAME"]] = {}
                        end
                        global[tree["#GLOBAL_NAME"]][branch] = include(path .. "." .. file)
                    elseif global then
                        -- Store the included file in the global table.
                        print("Named file detected: ", branch)
                        if not global[branch] then
                            global[branch] = {}
                        end
                        global[branch] = include(path .. "." .. file)
                    else
                        -- Include the file without storing it globally.
                        wasLoaded, errorCode = pcall(include, path .. "." .. file)
                    end
                end
            end
        elseif type(file) == "function" then
            -- If the current file is a function, call it.
            wasLoaded, errorCode = pcall(file)
            if global then
                
            end
        else
            -- Handle unsupported types.
            wasLoaded = false
            errorCode = "Unsupported type: " .. type(file)
        end

        -- Log any loading errors.
        if not wasLoaded then
            if type(file) == "string" then
                if debug then print("The file: " .. file .. " didn't load properly. Error code: " .. errorCode) end
            else
                if debug then print("The previous file: " .. path .. " didn't load properly. Error code: " .. errorCode) end
            end
        end
    end

    if debug then print("End of processing for: ", path) end
end

local modPath = "src_menureimagined"

MENU_REIMAGINED.MENU_TYPES = require("src_menureimagined.core.menuManager")

local modStructure = {
    characters = {}, -- No global variables created
    compatibility = {
        --["MENU_REIMAGINED"] = "menu_reimagined",
    },                                          -- No global variables created
    core = {
        ["#GLOBAL_NAME"] = "CORE",              -- MENU_REIMAGINED.CORE
        --["ImGUI"] = "imgui_support",          -- MENU_REIMAGINED.CORE.ImGUI
        ["HELPER"] = "helper",                  -- MENU_REIMAGINED.CORE.ImGUI
        --["MENU_TYPES"] = "menuTypes",         -- MENU_REIMAGINED.CORE.MENU_TYPES
        ["BASE"] = "base",                      -- MENU_REIMAGINED.CORE.BASE
    },
    utility = {
        ["SaveManager"] = "save_manager",       -- MENU_REIMAGINED.SaveManager
        ["STORAGE"] =  "storage"                -- MENU_REIMAGINED.STORAGE
    },
}

local patchFunctions = {
    function() --This one inits the SaveManager
        MENU_REIMAGINED.SaveManager.Init(MENU_REIMAGINED)
        MENU_REIMAGINED.SaveCallbacks = {
            PRE_DATA_SAVE = MENU_REIMAGINED.__SAVEMANAGER_UNIQUE_KEY ..
                MENU_REIMAGINED.SaveManager.Utility.CustomCallback.PRE_DATA_SAVE,
            POST_DATA_SAVE = MENU_REIMAGINED.__SAVEMANAGER_UNIQUE_KEY ..
                MENU_REIMAGINED.SaveManager.Utility.CustomCallback.POST_DATA_SAVE,
            PRE_DATA_LOAD = MENU_REIMAGINED.__SAVEMANAGER_UNIQUE_KEY ..
                MENU_REIMAGINED.SaveManager.Utility.CustomCallback.PRE_DATA_LOAD,
            POST_DATA_LOAD = MENU_REIMAGINED.__SAVEMANAGER_UNIQUE_KEY ..
                MENU_REIMAGINED.SaveManager.Utility.CustomCallback.POST_DATA_LOAD,
        }
        if debug then print("InitSaveManager") end
    end,
    function ()
        local timeNumber = os.date("%c"):gsub("[ /:%a]", "")
        print(timeNumber)
        MENU_REIMAGINED.CORE.BASE.IdleRNG:SetSeed(timeNumber)
        MENU_REIMAGINED.CORE.BASE.RandomRNG:SetSeed(timeNumber)
    end
    --[[
        
    function()
        print("NewRNG")
        MENU_REIMAGINED.DEFAULT_RNG:SetSeed(Isaac.GetTime())
    end

    ]]
}


treeInclude(modStructure, modPath, "MENU_REIMAGINED")


--MENU_REIMAGINED.SaveManager = include("src_MENU_REIMAGINED.utility.save_manager")

---@param entity Entity
---@return table "DataTable"
function MENU_REIMAGINED:GetEntityData(entity)
    local data = MENU_REIMAGINED.SaveManager.GetRunSave(entity, false)
    return data
end

function MENU_REIMAGINED:PostModsLoad()
    treeInclude(patchFunctions, " ", MENU_REIMAGINED)
end

MENU_REIMAGINED:AddCallback(ModCallbacks.MC_POST_MODS_LOADED, MENU_REIMAGINED.PostModsLoad)





