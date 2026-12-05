
---@type RecLib.Server.Utils
local utils = require "@rec_lib.server.sv_utils"

local Vehicle = require "@rec_lib.server.class.vehicle.sv_vehicle"

---@class RecLib.Server.Class.Vehicle.Skylift.Skylift: RecLib.Server.Class.Vehicle.Vehicle
---@field info RecLib.Shared.Class.Vehicle.Skylift.SkyliftConfigBuilder
local Skylift = {}
setmetatable(Skylift, { __index = Vehicle })
Skylift.__index = Skylift

---instantiation
---@param config RecLib.Shared.Class.Vehicle.Skylift.SkyliftConfigBuilder
---@return self
function Skylift:new(config)
    local instance = Vehicle:new(config)
    instance.info = config
    return instance
end

-- ---instantiate from handle
-- ---@return self|nil
-- function Skylift:newFromHandle(entityHandle)

-- -- Existence check
--     if DoesEntityExist(entityHandle) == false then
--         utils:debugPrint("Vehicle:newFromHandle: Entity does not exist for handle: " .. tostring(entityHandle))
--         return nil
--     end

--     ---@type RecLib.Shared.Class.Vehicle.Skylift.SkyliftConfigBuilder
--     local config = {
--         model = "",
--         handle = entityHandle,
--         modelHash = GetEntityModel(entityHandle),
--         coords = GetEntityCoords(entityHandle),
--         heading = GetEntityHeading(entityHandle),
--         useServerSetter = true,
--         isFreezeEntity = false,
--         isResolving = false
--     }

--     local instance = setmetatable({}, self)
--     instance.info = config

--     return instance
-- end

return Skylift
