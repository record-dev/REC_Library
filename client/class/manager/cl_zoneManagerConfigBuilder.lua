
---@class RecLib.Client.Class.Manager.ZoneManagerConfigBuilder
---@field zones table<string, RecLib.Client.Class.Zone.Zone>
local ZoneManagerConfigBuilder = {}
ZoneManagerConfigBuilder.__index = ZoneManagerConfigBuilder

---instantiation
---@return self
function ZoneManagerConfigBuilder:new()
    local instance = setmetatable({}, self)
    instance.zones = {}
    return instance
end

return ZoneManagerConfigBuilder
