local newMenuManager = {}

newMenuManager.Debug = true --MENU_REIMAGINED.debug

local customMainMenuType = {
    --previousVanilla = MainMenuType.TITLE,
    previousModded = nil,
    curModdedType = nil
}

local vanillaToMenuPos = {
    [MainMenuType.TITLE] = Vector(240,135),
    [MainMenuType.SAVES] = Vector(240,405),
    [MainMenuType.GAME] = Vector(240,675),
    [MainMenuType.DAILYRUN] = Vector(1200,945),
    [MainMenuType.CHARACTER] = Vector(240,945),
    [MainMenuType.SPECIALSEEDS] = Vector(240,1485),
    [MainMenuType.CHALLENGE] = Vector(-240,351),
    [MainMenuType.COLLECTION] = Vector(240,1215),
    [MainMenuType.STATS] = Vector(-240,1485),
    [MainMenuType.OPTIONS] = Vector(720,1215),
    [MainMenuType.CONTROLS] = Vector(720,1755),
    [MainMenuType.KEYCONFIG] = Vector(720,2025),
    [MainMenuType.ENDINGS] = Vector(720,405),
    [MainMenuType.BESTIARY] = Vector(-240,1805),
    [MainMenuType.MODCHALLENGES] = Vector(-710,351),
    [MainMenuType.MODS] = Vector(-1200,351)
}

if REPENTANCE_PLUS then
    vanillaToMenuPos[MainMenuType.ONLINELOBBY] = Vector(1200,405)
    vanillaToMenuPos[MainMenuType.FRIENDLOBBIES] = Vector(1200,675)
    vanillaToMenuPos[MainMenuType.MULTIPLAYER] = Vector(720,675)
    --[[MainMenuType.OPTIONSONLINE]] vanillaToMenuPos[20] = Vector(1200,1485)
    vanillaToMenuPos[MainMenuType.CREATELOBBY] = Vector(1680, 675)
    vanillaToMenuPos[MainMenuType.ONLINEAWARDS] = Vector(-240,2295)
end

local Vectors = {
    ScreenView = nil,
    MenuView = nil
}


function MenuManager.NewGetActiveMenu()
    local curMenu = customMainMenuType.curModdedType or MenuManager.GetActiveMenu()
    return curMenu
end

---@param menuType number|string
---@param kepModMenu? boolean
function MenuManager.NewSetActiveMenu(menuType, kepModMenu)
    if menuType then
        if type(menuType) == "number" then
            if not kepModMenu then
                customMainMenuType.curModdedType = nil
                Vectors.MenuView = nil
                Vectors.ScreenView = nil
            end
            MenuManager.SetActiveMenu(menuType)
        elseif type(menuType) == "string" then
            customMainMenuType.curModdedType = menuType
        else
            error("The given menuType type of " .. menuType .. " isn't supported")
        end
    else
        error("MenuType not given")
    end
end

---@param position? Vector|MainMenuType
---@param isforced? boolean
function MenuManager.NewSetViewPosition(position, isforced)
    ---@cast position Vector
    position = (type(position) == "number" and position == MainMenuType.CHARACTER)
        and Vector(240, 945) or position
    if isforced then
        Vectors.MenuView = position
    elseif position then
        MenuManager.SetViewPosition(position)
    elseif not (isforced and position) then
        Vectors.MenuView = nil
    end
    Vectors.ScreenView = position and MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(MenuManager.GetViewPosition())
        or Vectors.ScreenView
end

function MenuManager.NewGetViewPosition()
    if Vectors.MenuView then
        return MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(Vectors.ScreenView)
    else
        return MenuManager.GetViewPosition()
    end
end

function MenuManager.ToggleDebug()
    newMenuManager.Debug = not newMenuManager.Debug
end

function newMenuManager:OnMenuRender()
    local moddedMenu = MenuManager.NewGetActiveMenu()
    if customMainMenuType.previousModded ~= moddedMenu then
        --To a vanilla one
        if type(moddedMenu) == "number" then
            local callbacks = Isaac.GetCallbacks("MenuReimagined_OnModdedMenuUpdate")
            for k, callback in pairs(callbacks) do
                callback.Function(callback.Mod, moddedMenu, customMainMenuType.previousModded)
            end
            print("number", moddedMenu, vanillaToMenuPos[moddedMenu])
            customMainMenuType.previousModded = moddedMenu
            --We restore the Menu View
            Vectors.MenuView = nil
            Vectors.ScreenView = nil
            --To a moded one
        elseif type(moddedMenu) == "string" then
            local callbacks = Isaac.GetCallbacks("MenuReimagined_OnModdedMenuUpdate")
            for k, callback in pairs(callbacks) do
                callback.Function(callback.Mod, moddedMenu, customMainMenuType.previousModded)
            end
            --print("string", vanillaMenu, moddedMenu)
            customMainMenuType.previousModded = moddedMenu
        end
    end
    --print(Vectors.MenuView,Vectors.ScreenView)
    if Vectors.MenuView then
        
        if not MENU_REIMAGINED.CORE.HELPER:IsEqual(Vectors.MenuView, Vectors.ScreenView, true) then
            Vectors.ScreenView:Lerp(Vectors.MenuView, 0.09)
        end
        MenuManager.SetViewPosition(MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(Vectors.ScreenView))
    end
    if newMenuManager.Debug and
        (not Vectors.PrevScreen or math.round(Vectors.PrevScreen.X) ~= math.round(MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(MenuManager.GetViewPosition()).X)) then
        Vectors.PrevScreen = MENU_REIMAGINED.CORE.HELPER:MenuToScreenPosition(MenuManager.GetViewPosition())
        --print(Vectors.PrevScreen)
    end
end

MENU_REIMAGINED:AddPriorityCallback(ModCallbacks.MC_MAIN_MENU_RENDER, CallbackPriority.EARLY, newMenuManager
    .OnMenuRender)


return newMenuManager
