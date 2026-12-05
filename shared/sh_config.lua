
---[[
--
--                       ________ __________      ________________ ________ ________                
--                       ___  __ \___  ____/_____ __  ____/__  __ \___  __ \___  __ \               
--        ________       __  /_/ /__  __/   ___(_)_  /     _  / / /__  /_/ /__  / / /       ________
--        _/_____/       _  _, _/ _  /___   ___   / /___   / /_/ / _  _, _/ _  /_/ /        _/_____/
--                       /_/ |_|  /_____/   _(_)  \____/   \____/  /_/ |_|  /_____/                 
--                                                                                                  
---]]


---@class REC_Library.Shared.Config.Detected
---@field value any adopted value, "custom" when nothing was found
---@field resource string|nil name of the resource that matched, nil when nothing was found

---[[
---      This function is used to determine the configuration value based on the state of various resources.
---]]
---@param resourceChecks { resource: string, value: any, installed?: boolean }[] installed = true also takes a resource that is present but not started yet
---@return REC_Library.Shared.Config.Detected
local function detectConfigValue(resourceChecks)
    for _, check in ipairs(resourceChecks) do
        local status, result = pcall(GetResourceState, check.resource)
        if status and (result == 'started' or (check.installed == true and result ~= 'missing' and result ~= 'unknown')) then
            return { value = check.value, resource = check.resource, }
        elseif not status then
            print(('^6[REC_Library] Error calling GetResourceState for resource "%s": %s^0'):format(check.resource, tostring(result)))
        end
    end
    return { value = "custom", resource = nil, }
end

---@alias REC_Library.Shared.Config.MenuSound "open" | "navigate" | "change" | "select" | "back" | "close"

---@class REC_Library.Shared.Config
local config = {}

---@type boolean
config.debugMode = true

---[[
---     language settings.
---     'en' or 'ja' or 'custom'
---]]
---@type REC_Library.Shared.Enums.Languages 
config.language = "ja"

---[[
---     NUI theme.
---     "rec" is the RE:CORD look, "ox" reproduces the classic ox_lib look, "farm" is the ranch look
---     Resources can switch it at runtime with lib.setTheme, this value is the fallback
---]]
---@type REC_Library.Shared.Enums.Theme
config.theme = "rec"

---[[
---     Per theme options. "ox" reads the same convars ox_lib did, so a server.cfg
---     that already sets ox:primaryColor keeps its colour
---]]
---@type REC_Library.Shared.Config.ThemeOptions
config.themeOptions = {
    ox = {
        primaryColor = GetConvar("ox:primaryColor", "blue"),
        primaryShade = GetConvarInt("ox:primaryShade", 8),
    },
    farm = {},
}

---[[
---     Layout of the HUD text the NUI draws (lib.showHelpText / lib.showSubtitle)
---]]
config.ui = {

    ---[[
    ---     Help text (control hint), the NUI version of the GTA help text
    ---]]
    helpText = {

        ---[[
        ---     Default position (each help text can override it with data.position)
        ---]]
        ---@type REC_Library.Shared.Enums.HelpTextPosition
        position = "top-left",
        offset = {
            ---@type string
            x = "1.6vw",
            ---@type string
            y = "9vh",
        },

        ---[[
        ---     Widest the card can get (CSS units)
        ---]]
        ---@type string
        maxWidth = "380px",

        ---[[
        ---     Colour of the icon and the keycaps when the caller omits color
        ---]]
        ---@type string
        color = "#e2e8f0",

        ---[[
        ---     Font size multiplier (1.0 is the default)
        ---]]
        ---@type number
        fontScale = 1.25,

        ---[[
        ---     Enter and exit animation time
        ---]]
        ---@type integer
        animationDuration = 200, -- ms

        ---[[
        ---     Frontend sound played when a help text appears or its wording changes, false for silence
        ---     the same text shown again (a loop calling showHelpText every frame) stays silent
        ---]]
        ---@type { name: string, set: string }|false
        sound = { name = "Event_Message_Purple", set = "GTAO_FM_Events_Soundset", },

        ---[[
        ---     Key drawn for a GTA control token in the text ("~INPUT_CONTEXT~" becomes the [E] keycap)
        ---     a token missing here is drawn with its control name
        ---]]
        ---@type table<string, string>
        inputKeys = {
            INPUT_CONTEXT          = "E",
            INPUT_PICKUP           = "E",
            INPUT_TALK             = "E",
            INPUT_VEH_HORN         = "E",
            INPUT_ENTER            = "F",
            INPUT_VEH_EXIT         = "F",
            INPUT_DETONATE         = "G",
            INPUT_COVER            = "Q",
            INPUT_RELOAD           = "R",
            INPUT_MULTIPLAYER_INFO = "Z",
            INPUT_INTERACTION_MENU = "M",
            INPUT_SPRINT           = "SHIFT",
            INPUT_JUMP             = "SPACE",
            INPUT_DUCK             = "CTRL",
            INPUT_ATTACK           = "LMB",
            INPUT_AIM              = "RMB",
            INPUT_FRONTEND_ACCEPT  = "ENTER",
            INPUT_FRONTEND_CANCEL  = "ESC",
            INPUT_FRONTEND_RRIGHT  = "BACKSPACE",
            INPUT_FRONTEND_X       = "SPACE",
            INPUT_FRONTEND_UP      = "\u{2191}",
            INPUT_FRONTEND_DOWN    = "\u{2193}",
            INPUT_FRONTEND_LEFT    = "\u{2190}",
            INPUT_FRONTEND_RIGHT   = "\u{2192}",
            INPUT_CELLPHONE_UP     = "\u{2191}",
            INPUT_CELLPHONE_DOWN   = "\u{2193}",
            INPUT_CELLPHONE_LEFT   = "\u{2190}",
            INPUT_CELLPHONE_RIGHT  = "\u{2192}",
        },
    },

    ---[[
    ---     Subtitle (objective text at the bottom of the screen), the NUI version of the GTA subtitle
    ---]]
    subtitle = {

        ---[[
        ---     Distance from the bottom of the screen and the widest the text can get (CSS units)
        ---]]
        offset = {
            ---@type string
            y = "9vh",
        },
        ---@type string
        maxWidth = "60vw",

        ---[[
        ---     Draw a translucent box behind the text
        ---]]
        ---@type boolean
        background = true,

        ---[[
        ---     Colour of the speaker name when the caller omits color
        ---]]
        ---@type string
        color = "#fbbf24",

        ---[[
        ---     Font size multiplier (1.0 is the default)
        ---]]
        ---@type number
        fontScale = 1.25,

        ---[[
        ---     Display time used when duration is omitted (0 in the data keeps it until lib.hideSubtitle)
        ---]]
        ---@type integer
        defaultDuration = 5000, -- ms

        ---[[
        ---     Enter and exit animation time
        ---]]
        ---@type integer
        animationDuration = 200, -- ms
    },

    ---[[
    ---     Gauge (a value between 0 and max drawn as a bar or a ring), several can be on screen at once
    ---]]
    gauge = {

        ---[[
        ---     Default position (each gauge can override it with data.position), gauges at the same position stack
        ---]]
        ---@type REC_Library.Shared.Enums.HelpTextPosition
        position = "bottom-center",
        offset = {
            ---@type string
            x = "1.6vw",
            ---@type string
            y = "13.4vh",
        },

        ---[[
        ---     Width of a bar gauge (CSS units), each gauge can override it with data.width
        ---]]
        ---@type string
        width = "240px",

        ---[[
        ---     Colour of the fill when the caller omits color
        ---]]
        ---@type string
        color = "#e2e8f0",

        ---[[
        ---     Font size multiplier (1.0 is the default)
        ---]]
        ---@type number
        fontScale = 1.0,

        ---[[
        ---     Enter and exit animation time
        ---]]
        ---@type integer
        animationDuration = 200, -- ms
    },

    ---[[
    ---     List menu (lib.registerMenu / lib.showMenu), the NUI version of a MenuV menu
    ---]]
    menu = {

        ---[[
        ---     Distance from the screen edge (CSS units)
        ---     y applies to the top-* positions and keeps the banner below the REC_Notify stack
        ---]]
        offset = {
            ---@type string
            x = "2vw",
            ---@type string
            y = "12vh",
        },

        ---[[
        ---     Accent colour when the caller omits color (subtitle bar, selected row, sliders)
        ---]]
        ---@type string
        color = "#8feb61",

        ---[[
        ---     Keep the player in control while a menu is open (walk, drive, look around)
        ---     the mouse cursor stays hidden, so the menu is driven by keyboard and gamepad like MenuV
        ---     false takes the input away from the game and shows the cursor like a dialog does
        ---]]
        ---@type boolean
        keepInput = true,

        ---[[
        ---     Frontend sound for each menu action, false for silence
        ---]]
        ---@type table<REC_Library.Shared.Config.MenuSound, { name: string, set: string }|false>
        sounds = {
            open     = { name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET", },
            navigate = { name = "NAV_UP_DOWN", set = "HUD_FREEMODE_SOUNDSET", },
            change   = { name = "NAV_LEFT_RIGHT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET", },
            select   = { name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET", },
            back     = { name = "BACK", set = "HUD_FRONTEND_DEFAULT_SOUNDSET", },
            close    = { name = "BACK", set = "HUD_FRONTEND_DEFAULT_SOUNDSET", },
        },
    },
}

---[[
---      Checks per category, the first resource that is running wins
---]]
local detectChecks = {
    framework = {
        { resource = "ox_core", value = "ox" },
        { resource = "qbx_core", value = "qbx" },
        { resource = "es_extended", value = "esx" },
        { resource = "qb-core", value = "qb" },
        -- last on purpose: REC_Core stays dormant next to another core, so that core wins
        { resource = "REC_Core", value = "rec" },
    },
    inventory = {
        { resource = "ox_inventory", value = "ox" },
        { resource = "qb-inventory", value = "qb" },
    },
    bank = {
        { resource = "REC_Bank", value = "rec" },
        { resource = "okokBanking", value = "okok" },
        { resource = "tgg-banking", value = "tgg" },
        { resource = "Renewed-Banking", value = "renewed" },
        { resource = "qb-banking", value = "qb" },
        { resource = "esx_society", value = "esx" },
    },
    medical = {
        { resource = "REC_Medical", value = "rec" },
        { resource = "qb-ambulancejob", value = "qb" },
        { resource = "qbx_medical", value = "qbx" },
        { resource = "wasabi_ambulance_v2", value = "wsb_v2" },
        { resource = "wasabi_ambulance", value = "wsb_v1" },
    },
    target = {
        { resource = "ox_target", value = "ox" },
        { resource = "qb-target", value = "qb" },
    },
    door = {
        { resource = "qb-doorlock", value = "qb" },
        { resource = "ox_doorlock", value = "ox" },
    },
    vehiclefuel = {
        { resource = "ox_fuel", value = "ox" },
        { resource = "qb-fuel", value = "qb" },
        { resource = "LegacyFuel", value = "qb" },
        { resource = "lc_fuel", value = "lc" },
        { resource = "cdn-fuel", value = "cdn" },
    },
    vehiclekeys = {
        { resource = "qbx_vehiclekeys", value = "qbx" },
        { resource = "qb-vehiclekeys", value = "qb" },
        { resource = "wasabi_carlock", value = "wsb" },
    },
    dispatch = {
        { resource = "REC_Dispatch", value = "rec", installed = true }, -- the adapter checks the state on every call
        { resource = "lb-tablet", value = "lb-tablet" },
        { resource = "ps-dispatch", value = "ps-dispatch" },
    },
    notify = {
        { resource = "REC_Notify", value = "rec" },
        { resource = "okokNotify", value = "okok" },
        { resource = "ox_lib", value = "ox" },
    },
    clothing = {
        { resource = "REC_Clothing", value = "rec", installed = true }, -- first, REC_Clothing wins when both are installed
        { resource = "illenium-appearance", value = "illenium" },
        { resource = "rcore_clothing", value = "rcore" },
    },
    garage = {
        { resource = "REC_Garage", value = "rec" },
        { resource = "qbx_garages", value = "qbx" },
        { resource = "qb-garages", value = "qb" },
    },
    nametag = {
        { resource = "REC_NameTag", value = "rec" },
    },
}

---@type string[]
local categories = {
    "framework",
    "inventory",
    "bank",
    "medical",
    "target",
    "door",
    "vehiclefuel",
    "vehiclekeys",
    "dispatch",
    "notify",
    "clothing",
    "garage",
    "nametag",
}

---[[
---      Category names in display order, read-only
---]]
config.detectCategories = categories

---[[
---      Detect every category again and return the result per category
---      The values on config are fixed when this file is loaded, call this later to see resources that started after that
---]]
---@return table<string, REC_Library.Shared.Config.Detected>
function config.detect()
    local result = {}
    for _, category in ipairs(categories) do
        result[category] = detectConfigValue(detectChecks[category])
    end
    return result
end

---@type REC_Library.Shared.Enums.Framework
config.framework = detectConfigValue(detectChecks.framework).value

---@type REC_Library.Shared.Enums.Inventory
config.inventory = detectConfigValue(detectChecks.inventory).value

---@type REC_Library.Shared.Enums.Bank
config.bank = detectConfigValue(detectChecks.bank).value

---@type REC_Library.Shared.Enums.Medicals
config.medical = detectConfigValue(detectChecks.medical).value

---@type REC_Library.Shared.Enums.Target
config.target = detectConfigValue(detectChecks.target).value

---@type REC_Library.Shared.Enums.Doors
config.door = detectConfigValue(detectChecks.door).value

---@type REC_Library.Shared.Enums.Vehiclefuel
config.vehiclefuel = detectConfigValue(detectChecks.vehiclefuel).value

---@type REC_Library.Shared.Enums.Vehiclekeys
config.vehiclekeys = detectConfigValue(detectChecks.vehiclekeys).value

---@type REC_Library.Shared.Enums.Dispatch
config.dispatch = detectConfigValue(detectChecks.dispatch).value

---@type REC_Library.Shared.Enums.Notify
config.notify = detectConfigValue(detectChecks.notify).value

---@type REC_Library.Shared.Enums.Clothing
config.clothing = detectConfigValue(detectChecks.clothing).value

---@type REC_Library.Shared.Enums.Garage
config.garage = detectConfigValue(detectChecks.garage).value

---@type REC_Library.Shared.Enums.NameTag
config.nametag = detectConfigValue(detectChecks.nametag).value


---[[
---      You can freely change the resource names. Adjust as needed.
---]]
---@type table
config.resources = {
    target = {
        ox_target = "ox_target",
        qb_target = "qb-target",
    },
}

---[[
---      You can freely change the events names. Adjust as needed.
---]]
config.events = {
    onPlayerLoaded = {
        qbx    = "QBCore:Client:OnPlayerLoaded",
        esx     = "esx:playerLoaded",
        qb      = "QBCore:Client:OnPlayerLoaded",
        rec     = "REC_Core:client:onPlayerLoaded",
    },
    onPlayerLogOuted = {
        qbx    = "qbx_core:client:playerLoggedOut",
        esx     = "esx:playerLogout",
        qb      = "QBCore:Client:OnPlayerUnload",
        rec     = "REC_Core:client:onPlayerUnloaded",
    },
    onResourceStart = "onResourceStart",
    onResourceStop  = "onResourceStop"

}

return config

---@class REC_Library.Shared.Config.ThemeOptions
---@field ox { primaryColor: string, primaryShade: integer }
---@field farm? table
