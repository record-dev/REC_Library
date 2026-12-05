
---[[
---     subtitle (server)
---     Shows a subtitle on one client through the rec_lib NUI.
---]]

---@param playerId integer
---@param data RecLib.Lib.Subtitle.Data
function lib.showSubtitle(playerId, data)
    TriggerClientEvent("rec_lib:showSubtitle", playerId, data)
end

---@param playerId integer
---@param id? string
function lib.hideSubtitle(playerId, id)
    TriggerClientEvent("rec_lib:hideSubtitle", playerId, id)
end
