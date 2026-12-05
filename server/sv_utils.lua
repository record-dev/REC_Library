
---@type RecLib.Server.Config
local svCfg = require "@rec_lib.server.sv_config"

---@class RecLib.Server.Utils
local utils = {}

---@param ... any
function utils:debugPrint(...)
    if svCfg.debugMode == true then
        print("^6[debug]: ^0", ...)
    end
end

return utils