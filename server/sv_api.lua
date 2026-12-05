
---@class RecLib.Server.API
local api = {

    ---@class RecLib.Server.API.Class
    Class = {

        ---@class RecLib.Server.API.Class.Manager
        ---@field EntityManager RecLib.Server.Class.Manager.EntityManager
        ---@field EntityManagerConfigBuilder RecLib.Server.Class.Manager.EntityManagerConfigBuilder
        ---@field HeartbeatManager  RecLib.Server.Class.Manager.HeartbeatManager
        ---@field HeartbeatManagerConfigBuilder  RecLib.Server.Class.Manager.HeartbeatManagerConfigBuilder
        ---@field OwnershipManager RecLib.Server.Class.Manager.OwnershipManager
        ---@field OwnershipManagerConfigBuilder RecLib.Server.Class.Manager.OwnershipManagerConfigBuilder
        ---@field PlayerManager RecLib.Server.Class.Manager.PlayerManager
        ---@field PlayerManagerConfigBuilder RecLib.Server.Class.Manager.PlayerManagerConfigBuilder
        ---@field SequenceManager RecLib.Server.Class.Manager.SequenceManager
        ---@field SequenceManagerConfigBuilder RecLib.Server.Class.Manager.SequenceManagerConfigBuilder
        ---@field ServerManager RecLib.Server.Class.Manager.ServerManager
        ---@field ServerManagerConfigBuilder RecLib.Server.Class.Manager.ServerManagerConfigBuilder
        ---@field ZoneManager RecLib.Server.Class.Manager.ZoneManager
        ---@field ZoneManagerConfigBuilder RecLib.Server.Class.Manager.ZoneManagerConfigBuilder
        Manager = {
            ServerManager = require "@rec_lib.server.class.manager.sv_serverManager",
            ServerManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_serverManagerConfigBuilder",
            SequenceManager = require "@rec_lib.server.class.manager.sv_sequenceManager",
            SequenceManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_sequenceManagerConfigBuilder",
            EntityManager = require "@rec_lib.server.class.manager.sv_entityManager",
            EntityManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_entityManagerConfigBuilder",
            HeartbeatManager = require "@rec_lib.server.class.manager.sv_heartbeatManager",
            HeartbeatManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_heartbeatManagerConfigBuilder",
            OwnershipManager = require "@rec_lib.server.class.manager.sv_ownershipManager",
            OwnershipManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_ownershipManagerConfigBuilder",
            PlayerManager = require "@rec_lib.server.class.manager.sv_playerManager",
            PlayerManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_playerManagerConfigBuilder",
            ZoneManager = require "@rec_lib.server.class.manager.sv_zoneManager",
            ZoneManagerConfigBuilder = require "@rec_lib.server.class.manager.sv_zoneManagerConfigBuilder",
        },

        ---@class RecLib.Server.API.Class.Object
        ---@field Object RecLib.Server.Class.Object.Object
        Object = {
            Object = require "@rec_lib.server.class.object.sv_object",
        },

        ---@class RecLib.Server.API.Class.Ped
        ---@field Ped RecLib.Server.Class.Ped.Ped
        Ped = {
            Ped = require "@rec_lib.server.class.ped.sv_ped",
        },

        ---@class RecLib.Server.API.Class.Player
        ---@field Player RecLib.Server.Class.Player.Player
        ---@field PlayerConfigBuilder RecLib.Server.Class.Player.PlayerConfigBuilder
        Player = {
            Player = require "@rec_lib.server.class.player.sv_player",
            PlayerConfigBuilder = require "@rec_lib.server.class.player.sv_playerConfigBuilder",
        },

        ---@class RecLib.Server.API.Class.Vehicle
        ---@field Vehicle RecLib.Server.Class.Vehicle.Vehicle
        Vehicle = {
            Vehicle = require "@rec_lib.server.class.vehicle.sv_vehicle",

            ---@class RecLib.Server.API.Class.Vehicle.Skylift
            ---@field Skylift RecLib.Server.Class.Vehicle.Skylift.Skylift
            Skylift = {
                Skylift = require "@rec_lib.server.class.vehicle.skylift.sv_skylift",
            },
        },

        ---@class RecLib.Server.API.Class.Staff
        ---@field Staff RecLib.Server.Class.Staff.Staff
        ---@field StaffConfig RecLib.Server.Class.Staff.StaffConfig
        Staff = {
            Staff = require "@rec_lib.server.class.staff.sv_staff",
            StaffConfig = require "@rec_lib.server.class.staff.sv_staffConfig",
        },

        ---@class RecLib.Server.API.Class.Web
        ---@field WebAudit RecLib.Server.Class.Web.WebAudit
        ---@field WebAuth RecLib.Server.Class.Web.WebAuth
        ---@field WebConfig RecLib.Server.Class.Web.WebConfig
        ---@field WebConfigStore RecLib.Server.Class.Web.WebConfigStore
        ---@field WebSettingConfigBuilder RecLib.Server.Class.Web.WebSettingConfigBuilder
        Web = {
            WebAudit = require "@rec_lib.server.class.web.sv_webAudit",
            WebAuth = require "@rec_lib.server.class.web.sv_webAuth",
            WebConfig = require "@rec_lib.server.class.web.sv_webConfig",
            WebConfigStore = require "@rec_lib.server.class.web.sv_webConfigStore",
            WebSettingConfigBuilder = require "@rec_lib.server.class.web.sv_webSettingConfigBuilder",
        },
    },
}

return api