
---[[
---     gauge (server)
---     Shows and drives a gauge on one client through the rec_lib NUI.
---]]

---@param playerId integer
---@param data RecLib.Lib.Gauge.Data
function lib.showGauge(playerId, data)
    TriggerClientEvent("rec_lib:showGauge", playerId, data)
end

---@param playerId integer
---@param id string
---@param patch RecLib.Lib.Gauge.Patch | number
function lib.updateGauge(playerId, id, patch)
    TriggerClientEvent("rec_lib:updateGauge", playerId, id, patch)
end

---@param playerId integer
---@param id? string
function lib.hideGauge(playerId, id)
    TriggerClientEvent("rec_lib:hideGauge", playerId, id)
end
