
---[[
---     NUI bridge
---     One place that talks to web/, keeps the focus owners, and pushes the
---     locales/web/<language>.json strings once the page is ready.
---]]

---@type REC_Library.Shared.Config
local shCfg = require "@REC_Library.shared.sh_config"

---@type REC_Library.Shared.Enums
local shEnums = require "@REC_Library.shared.sh_enums"

---@type REC_Library.Client.Utils
local utils = require "@REC_Library.client.cl_utils"

---@class REC_Library.Client.UI.Nui
local nui = {}

---@type table<string, boolean>
local focusOwners = {}

---@type boolean
local isReady = false

---@type fun()[]
local readyHandlers = {}

---@type table<string, boolean>
local busyOwners = {}

---@type boolean
local pending = false

---@type boolean
local remounting = false

---@type boolean
local flushing = false

---@type integer
local mountSequence = 0

---@type { action: string, data: any }[]
local queue = {}

---@type { name: string, options: table|nil }|nil
local lastSent = nil

---@type { owner: string, name: string, options: table|nil }[]
local overrides = {}

---@param action string
---@param data? any
---@param seq? integer
local function post(action, data, seq)
    SendNUIMessage({ action = action, data = data, seq = seq, })
end

---[[
---     While the page remounts only setTheme and setLocale go out, the rest waits in the queue
---]]
---@param action string
---@param data? any
---@param seq? integer mount sequence, only setTheme and setLocale carry it
function nui:send(action, data, seq)

    if remounting == true and flushing == false and action ~= "setTheme" and action ~= "setLocale" then
        queue[#queue+1] = { action = action, data = data, }
        return
    end

    post(action, data, seq)
end

---[[
---     Focus stays on while any owner holds it
---     a menu on its own leaves the game input alone (no cursor), a dialog on top takes it back
---]]
---@param owner string
---@param toggle boolean
function nui:focus(owner, toggle)

    focusOwners[owner] = toggle == true and true or nil

    local hasFocus = next(focusOwners) ~= nil
    local menuOnly = self:isOnlyFocus("menu")
    local keepInput = hasFocus == true and menuOnly == true and shCfg.ui.menu.keepInput == true

    SetNuiFocus(hasFocus, hasFocus == true and keepInput == false)
    SetNuiFocusKeepInput(keepInput)
    self:send("setMenuInputEnabled", menuOnly)
    self:flushPending()
end

---@param owner string
---@return boolean
function nui:hasFocus(owner)
    return focusOwners[owner] == true
end

---@param owner string
---@return boolean
function nui:isOnlyFocus(owner)
    if focusOwners[owner] ~= true then return false end
    for key in pairs(focusOwners) do
        if key ~= owner then return false end
    end
    return true
end

---@return boolean
function nui:isReady()
    return isReady
end

---[[
---     Runs every time the page reports ready, so an overlay can send its state again after a NUI reboot
---]]
---@param handler fun()
function nui:onReady(handler)
    readyHandlers[#readyHandlers+1] = handler
end

---@param name string
---@return table<string, string>|nil
local function loadStrings(name)

    local raw = LoadResourceFile(GetCurrentResourceName(), ("locales/web/%s.json"):format(name))
    if raw == nil then
        return nil
    end

    local decoded = json.decode(raw)
    if type(decoded) ~= "table" then
        utils:debugPrint(("^1failed to decode locales/web/%s.json...^0"):format(name))
        return nil
    end

    return decoded
end

---[[
---     Theme
---     web/ picks the skin by name, the options are the per theme knobs from sh_config
---     A resource can lay its own theme over the config one, the last override wins
---]]
---@return string
local function owner()
    return GetInvokingResource() or GetCurrentResourceName()
end

---@param options table|nil
---@return table|nil
local function copyOptions(options)

    if options == nil then
        return nil
    end

    local copy = {}
    for key, value in pairs(options) do
        copy[key] = value
    end
    return copy
end

---@param a { name: string, options: table|nil }
---@param b { name: string, options: table|nil }
---@return boolean
local function sameTheme(a, b)

    if a.name ~= b.name then
        return false
    end

    local left, right = a.options or {}, b.options or {}
    for key, value in pairs(left) do
        if right[key] ~= value then return false end
    end
    for key in pairs(right) do
        if left[key] == nil then return false end
    end
    return true
end

---@return REC_Library.Client.UI.Nui.Theme
local function effectiveTheme()

    local top = overrides[#overrides]
    if top ~= nil then
        return { name = top.name, options = copyOptions(top.options), owner = top.owner, }
    end

    return { name = shCfg.theme, options = copyOptions(shCfg.themeOptions[shCfg.theme]), }
end

---[[
---     True while a dialog, a context menu or a progress is on screen (a menu alone does not count)
---]]
---@return boolean
function nui:isBusy()

    if next(busyOwners) ~= nil then
        return true
    end

    for key in pairs(focusOwners) do
        if key ~= "menu" then return true end
    end
    return false
end

---[[
---     Marks or clears a busy owner, and applies a held theme once nothing is busy
---]]
---@param name string
---@param busy boolean
function nui:setBusy(name, busy)
    busyOwners[name] = busy == true and true or nil
    self:flushPending()
end

---@return boolean
function nui:isRemounting()
    return remounting
end

---@return boolean
function nui:hasPendingTheme()
    return pending
end

---[[
---     Sends the effective theme when it differs from the last one sent
---     Waits (pending) while a dialog or a progress is on screen, since the remount would wipe it
---     Also waits while a remount is running, finishMount picks it up
---     Same name with other options is only sent, the page does not remount for it
---]]
---@return boolean sent
function nui:applyTheme()

    if isReady == false then
        return false
    end

    local theme = effectiveTheme()
    if lastSent ~= nil and sameTheme(lastSent, theme) == true then
        pending = false
        return false
    end

    if remounting == true then
        pending = true
        return false
    end

    if lastSent ~= nil and lastSent.name == theme.name then
        pending = false
        lastSent = { name = theme.name, options = copyOptions(theme.options), }
        self:send("setTheme", theme)
        TriggerEvent("REC_Library:themeChanged", theme)
        return true
    end

    if self:isBusy() == true then
        pending = true
        return false
    end

    pending = false
    lastSent = { name = theme.name, options = copyOptions(theme.options), }
    self:startRemount(theme)
    TriggerEvent("REC_Library:themeChanged", theme)
    return true
end

---[[
---     Applies the held theme when nothing blocks it any more
---]]
function nui:flushPending()
    if pending == true and self:isBusy() == false then
        self:applyTheme()
    end
end

---[[
---     Every message that remounts the page gets the next sequence number
---     The page sends the last one back with mounted, an older one is ignored
---]]
---@param theme REC_Library.Client.UI.Nui.Theme
---@param strings? table<string, string> sent as setLocale right after the theme
function nui:startRemount(theme, strings)

    remounting = true
    mountSequence = mountSequence + 1
    self:send("setTheme", theme, mountSequence)

    if strings ~= nil then
        mountSequence = mountSequence + 1
        self:send("setLocale", strings, mountSequence)
    end

    -- fall back when the page never reports mounted
    local sequence = mountSequence
    SetTimeout(1000, function ()
        if remounting == true and sequence == mountSequence then
            nui:finishMount()
        end
    end)
end

---[[
---     The remounted tree has its listeners now, so the queued messages, the ui config
---     and the overlay states go out in this order
---     A theme that arrived during the remount goes out last
---]]
function nui:finishMount()

    flushing = true

    local queued = queue
    queue = {}
    for _, message in ipairs(queued) do
        post(message.action, message.data)
    end

    self:send("setUiConfig", self:uiConfig())

    for _, handler in ipairs(readyHandlers) do
        local ok, err = pcall(handler)
        if ok == false then
            utils:debugPrint(("^1failed to run ready handler... %s^0"):format(tostring(err)))
        end
    end

    flushing = false
    remounting = false

    self:flushPending()
end

---[[
---     Lays a theme over the config one for the calling resource, the last override wins
---     options nil uses config.themeOptions of that theme
---]]
---@param name string
---@param options? table
---@return boolean
function lib.setTheme(name, options)

    if type(name) ~= "string" or shEnums.Themes[name] == nil then
        utils:debugPrint(("^3unknown theme name: %s...^0"):format(tostring(name)))
        return false
    end

    if options ~= nil and type(options) ~= "table" then
        utils:debugPrint("^3theme options must be a table...^0")
        return false
    end

    local resource = owner()
    for i = #overrides, 1, -1 do
        if overrides[i].owner == resource then
            table.remove(overrides, i)
        end
    end

    overrides[#overrides+1] = {
        owner = resource,
        name = name,
        options = copyOptions(options or shCfg.themeOptions[name]),
    }

    nui:applyTheme()
    return true
end

---[[
---     Removes the override of the calling resource
---]]
---@return boolean hadOverride
function lib.resetTheme()

    local resource = owner()
    local removed = false
    for i = #overrides, 1, -1 do
        if overrides[i].owner == resource then
            table.remove(overrides, i)
            removed = true
        end
    end

    if removed == false then
        return false
    end

    nui:applyTheme()
    return true
end

---[[
---     The theme on screen, or the pending one while a dialog holds it
---]]
---@return REC_Library.Client.UI.Nui.Theme
function lib.getTheme()
    return effectiveTheme()
end

---@param resource string
AddEventHandler("onClientResourceStop", function (resource)

    local removed = false
    for i = #overrides, 1, -1 do
        if overrides[i].owner == resource then
            table.remove(overrides, i)
            removed = true
        end
    end

    if removed == true then
        nui:applyTheme()
    end
end)

exports("getTheme", lib.getTheme)
exports("setTheme", lib.setTheme)
exports("resetTheme", lib.resetTheme)

-- a bad config.theme falls back to rec
if shEnums.Themes[shCfg.theme] == nil then
    utils:debugPrint(("^3unknown config.theme: %s, using rec...^0"):format(tostring(shCfg.theme)))
    shCfg.theme = shEnums.Themes.rec
end

---[[
---     Layout of the HUD text, the per widget knobs from sh_config
---]]
---@return table
function nui:uiConfig()

    local helpTextCfg, subtitleCfg, gaugeCfg, menuCfg = shCfg.ui.helpText, shCfg.ui.subtitle, shCfg.ui.gauge, shCfg.ui.menu

    return {
        helpText = {
            position          = helpTextCfg.position,
            offsetX           = helpTextCfg.offset.x,
            offsetY           = helpTextCfg.offset.y,
            maxWidth          = helpTextCfg.maxWidth,
            fontScale         = helpTextCfg.fontScale,
            animationDuration = helpTextCfg.animationDuration,
        },
        subtitle = {
            offsetY           = subtitleCfg.offset.y,
            maxWidth          = subtitleCfg.maxWidth,
            background        = subtitleCfg.background,
            fontScale         = subtitleCfg.fontScale,
            animationDuration = subtitleCfg.animationDuration,
        },
        gauge = {
            position          = gaugeCfg.position,
            offsetX           = gaugeCfg.offset.x,
            offsetY           = gaugeCfg.offset.y,
            width             = gaugeCfg.width,
            fontScale         = gaugeCfg.fontScale,
            animationDuration = gaugeCfg.animationDuration,
        },
        menu = {
            offsetX           = menuCfg.offset.x,
            offsetY           = menuCfg.offset.y,
        },
    }
end

RegisterNUICallback("ready", function (_, cb)
    cb(1)

    isReady = true
    pending = false

    local theme = effectiveTheme()
    lastSent = { name = theme.name, options = copyOptions(theme.options), }
    queue = {}
    nui:startRemount(theme, loadStrings(shCfg.language) or loadStrings("en") or {})
    TriggerEvent("REC_Library:themeChanged", theme)
end)

---[[
---     The page reports every time its keyed tree mounted, after all overlays subscribed
---     Safe to receive more than once, it only sends the state again
---     A mounted with an older sequence belongs to a remount that is already replaced
---]]
---@param data? { seq?: integer }
RegisterNUICallback("mounted", function (data, cb)
    cb(1)

    if type(data) == "table" and type(data.seq) == "number" and data.seq ~= mountSequence then
        utils:debugPrint(("^3ignored a stale mounted: %d, now %d...^0"):format(data.seq, mountSequence))
        return
    end

    nui:finishMount()
end)



---[[
---     Clipboard
---]]
---@param text string
function lib.setClipboard(text)
    nui:send("clipboard", { text = tostring(text), })
end

exports("setClipboard", lib.setClipboard)

return nui

---@class REC_Library.Client.UI.Nui.Theme
---@field name REC_Library.Shared.Enums.Theme
---@field options table|nil
---@field owner string|nil resource that set the override, nil for the config theme
