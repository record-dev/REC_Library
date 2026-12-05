
---@class RecLib.Client.Class.UI.Managers.HelpTextManager
---@field info RecLib.Client.Class.UI.HelpTextConfigBuilder
local HelpTextManager = {}
HelpTextManager.__index = HelpTextManager

---instantiation
---@param config RecLib.Client.Class.UI.HelpTextConfigBuilder
---@return self
function HelpTextManager:new(config)
    local instance = setmetatable({}, self)
    return instance
end

return HelpTextManager
