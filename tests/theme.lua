
local callbacks, handlers, messages, events, timers, modules = {}, {}, {}, {}, {}, {}
local invoking = "resource_a"
local noFocusCalls = 0

modules["@REC_Library.client.cl_utils"] = { debugPrint = function () end, }
local config = {
    theme = "rec",
    language = "en",
    themeOptions = { ox = { primaryColor = "blue", primaryShade = 8, }, farm = {}, },
    ui = {
        helpText = { position = "a", offset = { x = 0, y = 0, }, maxWidth = 1, fontScale = 1, animationDuration = 1, },
        subtitle = { offset = { x = 0, y = 0, }, maxWidth = 1, background = true, fontScale = 1, animationDuration = 1, },
        gauge = { position = "a", offset = { x = 0, y = 0, }, width = 1, fontScale = 1, animationDuration = 1, },
        menu = { offset = { x = 0, y = 0, }, keepInput = true, },
    },
}
modules["@REC_Library.shared.sh_config"] = config

function require(name)
    if modules[name] ~= nil then return modules[name] end
    local path = name:gsub("^@REC_Library%.", ""):gsub("%.", "/") .. ".lua"
    local module = assert(loadfile(path))()
    modules[name] = module
    return module
end
function GetInvokingResource() return invoking end
function GetCurrentResourceName() return "REC_Library" end
function RegisterNUICallback(name, handler) callbacks[name] = handler end
function AddEventHandler(name, handler) handlers[name] = handler end
function TriggerEvent(name, ...) events[#events+1] = { name = name, args = { ..., }, } end
function SendNUIMessage(message) messages[#messages+1] = message end
function SetTimeout(_, callback) timers[#timers+1] = callback end
function SetNuiFocus() noFocusCalls = noFocusCalls + 1 end
function SetNuiFocusKeepInput() end
function LoadResourceFile() return nil end
function exports() end
json = { decode = function () return {} end, }

local passed = 0
local function check(condition, message)
    assert(condition, message)
    passed = passed + 1
end

---@return table nui a freshly loaded cl_nui module
local function boot()
    callbacks, handlers, messages, events, timers = {}, {}, {}, {}, {}
    lib = {}
    return assert(loadfile("client/ui/cl_nui.lua"))()
end

local function actions()
    local list = {}
    for i, message in ipairs(messages) do list[i] = message.action end
    return table.concat(list, ",")
end
local function count(action)
    local total = 0
    for _, message in ipairs(messages) do
        if message.action == action then total = total + 1 end
    end
    return total
end
local function lastTheme()
    for i = #messages, 1, -1 do
        if messages[i].action == "setTheme" then return messages[i].data end
    end
end
local function mount()
    local acknowledged = false
    callbacks.mounted({ theme = "x", locale = "en", }, function () acknowledged = true end)
    check(acknowledged, "mounted must be acknowledged")
end
local function ready()
    local acknowledged = false
    callbacks.ready({}, function () acknowledged = true end)
    check(acknowledged, "ready must be acknowledged")
    mount()
    messages = {}
    events = {}
end

-- config fallback for a bad theme
config.theme = "bogus"
local nui = boot()
check(config.theme == "rec" and lib.getTheme().name == "rec", "bad config.theme falls back to rec")
config.theme = "rec"

-- startup: setTheme, setLocale, queue, mounted flush order
nui = boot()
local replayed = 0
nui:onReady(function ()
    replayed = replayed + 1
    nui:send("helpText", { text = "again", })
end)
callbacks.ready({}, function () end)
check(actions() == "setTheme,setLocale", "ready sends theme and locale only")
check(nui:isRemounting() == true and events[1].name == "REC_Library:themeChanged", "remounting and themeChanged at startup")
nui:send("helpText", { text = "queued", })
nui:send("setLocale", {})
check(count("helpText") == 0 and count("setLocale") == 2, "queue holds everything but theme and locale")
mount()
check(actions() == "setTheme,setLocale,setLocale,helpText,setUiConfig,helpText", "flush order: queue, uiConfig, ready handlers")
check(messages[#messages - 2].data.text == "queued" and messages[#messages].data.text == "again", "queued message first, replay last")
check(nui:isRemounting() == false and replayed == 1, "remount finished")
mount()
check(replayed == 2 and count("setUiConfig") == 2, "mounted is idempotent")
nui:send("helpText", {})
check(count("helpText") == 4, "direct send once mounted")

-- fallback timer
nui = boot()
callbacks.ready({}, function () end)
nui:send("gauge", {})
check(count("gauge") == 0, "queued before the fallback")
timers[#timers]()
check(count("gauge") == 1 and count("setUiConfig") == 1 and nui:isRemounting() == false, "timeout finishes the mount")
mount()
timers[#timers]()
check(count("setUiConfig") == 2, "late timer does nothing once mounted")

-- set / dedupe / reset
nui = boot()
ready()
check(lib.setTheme("farm") == true, "set farm")
check(count("setTheme") == 1 and lastTheme().name == "farm" and lastTheme().owner == "resource_a", "farm sent with owner")
check(events[1].name == "REC_Library:themeChanged" and events[1].args[1].name == "farm", "themeChanged on change")
mount()
check(lib.getTheme().name == "farm" and lib.getTheme().owner == "resource_a", "getTheme is effective")
check(lib.setTheme("farm") == true and count("setTheme") == 1, "same theme is not sent again")
check(lib.setTheme("farm", {}) == true and count("setTheme") == 1, "empty options equal config options")
check(lib.setTheme("farm", { x = 1, }) == true and count("setTheme") == 2, "different options are sent")
mount()
check(lib.resetTheme() == true and lastTheme().name == "rec" and lastTheme().owner == nil, "reset goes back to config theme")
mount()
check(lib.resetTheme() == false, "reset without a slot returns false")
check(lib.getTheme().owner == nil and lib.getTheme().name == "rec", "getTheme falls back to config")

-- invalid input
local before = count("setTheme")
check(lib.setTheme("nope") == false and lib.setTheme(nil) == false and lib.setTheme(1) == false, "unknown name")
check(lib.setTheme("ox", "blue") == false, "options must be a table")
check(count("setTheme") == before, "invalid input sends nothing")
check(lib.setTheme("ox") == true and lastTheme().options.primaryColor == "blue", "nil options use config.themeOptions")
mount()
lib.resetTheme()
mount()

-- shallow options compare against the config theme
config.theme = "ox"
nui = boot()
ready()
check(lib.setTheme("ox", { primaryColor = "blue", primaryShade = 8, }) == true and count("setTheme") == 0, "equal options are skipped")
lib.resetTheme()
config.theme = "rec"

-- order, per owner replacement, resource stop
nui = boot()
ready()
lib.setTheme("ox")
mount()
invoking = "resource_b"
lib.setTheme("farm")
mount()
check(lib.getTheme().name == "farm" and lib.getTheme().owner == "resource_b", "last override wins")
invoking = "resource_a"
lib.setTheme("rec")
mount()
check(lib.getTheme().name == "rec" and lib.getTheme().owner == "resource_a", "re-set moves the slot to the end")
lib.setTheme("ox")
check(lib.getTheme().name == "ox", "same owner replaces its own slot")
mount()
lib.resetTheme()
mount()
check(lib.getTheme().name == "farm" and lib.getTheme().owner == "resource_b", "reset reveals the previous override")
handlers.onClientResourceStop("resource_c")
check(lib.getTheme().owner == "resource_b", "unrelated stop changes nothing")
local sent = count("setTheme")
handlers.onClientResourceStop("resource_b")
check(lib.getTheme().name == "rec" and count("setTheme") == sent + 1, "stop removes the slot and recomputes")
mount()

-- pending while a dialog or progress is open
nui = boot()
ready()
nui:focus("menu", true)
lib.setTheme("farm")
check(count("setTheme") == 1, "a menu alone does not block")
mount()
nui:focus("menu", false)
nui:focus("alert", true)
messages = {}
invoking = "resource_a"
lib.setTheme("ox")
check(count("setTheme") == 0 and nui:hasPendingTheme() == true, "dialog holds the theme")
check(lib.getTheme().name == "ox", "getTheme shows the pending theme")
nui:focus("alert", false)
check(count("setTheme") == 1 and lastTheme().name == "ox" and nui:hasPendingTheme() == false, "released focus applies it")
mount()
nui:setBusy("progress", true)
lib.setTheme("farm")
check(count("setTheme") == 1 and nui:hasPendingTheme() == true, "progress holds the theme")
nui:setBusy("progress", false)
check(count("setTheme") == 2 and lastTheme().name == "farm", "progress end applies it")
mount()
nui:focus("input", true)
lib.setTheme("ox")
lib.setTheme("farm")
nui:focus("input", false)
check(count("setTheme") == 2 and nui:hasPendingTheme() == false, "pending that returns to the sent theme sends nothing")
nui:focus("context", true)
nui:setBusy("progress", true)
lib.setTheme("ox")
nui:focus("context", false)
check(nui:hasPendingTheme() == true and count("setTheme") == 2, "still busy while progress runs")
nui:setBusy("progress", false)
check(count("setTheme") == 3, "applied once everything is free")

-- queue follows a runtime remount too
mount()
messages = {}
lib.setTheme("rec")
nui:send("progress", {})
check(actions() == "setTheme", "send during a runtime remount is queued")
mount()
check(actions() == "setTheme,progress,setUiConfig", "runtime remount flushes the queue")

-- options only: same name never remounts, nothing is queued
nui = boot()
ready()
lib.setTheme("ox")
mount()
messages = {}
check(lib.setTheme("ox", { primaryColor = "teal", }) == true, "options change accepted")
check(actions() == "setTheme" and lastTheme().options.primaryColor == "teal", "options change is sent")
check(nui:isRemounting() == false, "options change does not remount")
nui:send("helpText", {})
check(count("helpText") == 1, "sends are not held after an options change")
check(messages[1].seq == nil, "options change carries no sequence")

-- stale mounted: only the latest sequence finishes the remount
nui = boot()
callbacks.ready({}, function () end)
local first = messages[#messages].seq
check(messages[1].seq ~= nil and first == messages[1].seq + 1, "theme and locale carry increasing sequences")
nui:send("alert", {})
callbacks.mounted({ seq = messages[1].seq, }, function () end)
check(nui:isRemounting() == true and count("alert") == 0, "stale mounted is ignored")
callbacks.mounted({ seq = first, }, function () end)
check(nui:isRemounting() == false and count("alert") == 1, "latest mounted finishes")
callbacks.mounted({}, function () end)
check(count("setUiConfig") == 2, "mounted without a sequence is still accepted")

-- a theme during a remount waits, then goes out after the flush
nui = boot()
ready()
lib.setTheme("ox")
local firstSeq = messages[#messages].seq
messages = {}
lib.setTheme("farm")
check(count("setTheme") == 0 and nui:hasPendingTheme() == true, "theme during a remount is held")
nui:send("alert", {})
callbacks.mounted({ seq = firstSeq, }, function () end)
check(actions() == "alert,setUiConfig,setTheme" and lastTheme().name == "farm", "queue flushes before the held theme")
check(messages[#messages].seq == firstSeq + 1, "held theme gets the next sequence")
callbacks.mounted({ seq = firstSeq, }, function () end)
check(nui:isRemounting() == true, "mounted of the older remount does not end the new one")
callbacks.mounted({ seq = firstSeq + 1, }, function () end)
check(nui:isRemounting() == false, "newest mounted ends it")

-- an error inside a progress releases busy and progress
nui = boot()
ready()
modules["@REC_Library.client.ui.cl_nui"] = nui
lib.addKeybind = function () end
cache = { ped = 1, }
promise = { new = function () return { resolve = function () end, } end, }
Citizen = { Await = function () return true end, }
TaskStartScenarioInPlace = function () error("boom") end
ClearPedTasks = function () end
CreateThread = function () end
assert(loadfile("client/ui/cl_progress.lua"))()
lib.setTheme("farm")
mount()
messages = {}
local okRun, errRun = pcall(lib.progressBar, { duration = 1000, anim = { scenario = "x", }, })
check(okRun == false and tostring(errRun):find("boom", 1, true) ~= nil, "error reaches the caller")
check(lib.progressActive() == false and nui:isBusy() == false, "progress and busy are released")
lib.setTheme("ox")
check(count("setTheme") == 1 and nui:hasPendingTheme() == false, "theme is not held after the error")
mount()
TaskStartScenarioInPlace = function () end
check(lib.progressBar({ duration = 1000, anim = { scenario = "x", }, }) == true, "next progress runs normally")

print(("theme: %d checks passed"):format(passed))
