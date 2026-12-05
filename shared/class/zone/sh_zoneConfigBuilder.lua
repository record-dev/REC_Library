
---@type RecLib.Shared.Enums
local sh_enum = require "@rec_lib.shared.sh_enums"

---@class RecLib.Shared.Class.Zone.ZoneConfig
---@field name string
---@field roomKey string
---@field roomHashKey integer
---@field zone RecLib.Shared.Zone.Self
---@field zoneType RecLib.Shared.Enums.ZoneType
---@field options RecLib.Shared.Class.Zone.PolyZoneConfigBuilder|RecLib.Shared.Class.Zone.BoxZoneConfigBuilder|RecLib.Shared.Class.Zone.SphereZoneConfigBuilder
---@field isCreated boolean
---@field isResolving boolean

---@class RecLib.Shared.Class.Zone.ZoneConfigBuilder: RecLib.Shared.Class.Zone.ZoneConfig
local ZoneConfigBuilder = {}
ZoneConfigBuilder.__index = ZoneConfigBuilder

---instantiation
---@param zoneName string Distinguished name of the zone
---@param zoneType RecLib.Shared.Enums.ZoneType Type of generated zone
---@param options RecLib.Shared.Class.Zone.PolyZoneConfigBuilder|RecLib.Shared.Class.Zone.BoxZoneConfigBuilder|RecLib.Shared.Class.Zone.SphereZoneConfigBuilder Zone ConfigBuilder built into a table
---@return self
function ZoneConfigBuilder:new(zoneName, zoneType, options)
    assert(type(zoneName) == "string", "zoneName must be a string")
    assert(zoneType ~= nil and sh_enum.ZoneType[zoneType] ~= nil, "zoneType was invalid.")
    assert(options ~= nil and type(options) == "table", "options must be a meta table")
    local instance = setmetatable({}, self)
    instance.name = zoneName
    instance.roomKey = ""
    instance.roomHashKey = 0
    instance.zone = nil
    instance.zoneType = zoneType
    instance.options = options
    instance.isCreated = false
    instance.isResolving = false
    return instance
end

---@param roomKey integer|string|nil
---@return self
function ZoneConfigBuilder:setRoomKey(roomKey)
    if roomKey == nil then return self end
    local valueType = type(roomKey)
    self.roomKey = valueType == "number" and tostring(roomKey) or roomKey
    self.roomHashKey = valueType == "string" and joaat(roomKey) or roomKey
    return self
end

---Convert in build-like table format
---@return table
function ZoneConfigBuilder:build()
    local finalOptions = {}
    for k, v in pairs(self) do
        if v ~= nil then finalOptions[k] = v end
    end
    return finalOptions
end

return ZoneConfigBuilder
