
---[[
---     helpText (server)
---     Shows a help text on one client through the rec_lib NUI.
---]]

---@param playerId integer
---@param data RecLib.Lib.HelpText.Data
function lib.showHelpText(playerId, data)
    TriggerClientEvent("rec_lib:showHelpText", playerId, data)
end

---@param playerId integer
---@param id? string
function lib.hideHelpText(playerId, id)
    TriggerClientEvent("rec_lib:hideHelpText", playerId, id)
end
