 
---@class RecLib.Shared.API
local api = {

    ---@class RecLib.Shared.Class
    Class = {

        ---@class RecLib.Shared.Class.Entity
        ---@field EntityProofsConfigBuilder RecLib.Shared.Class.Entity.EntityProofsConfigBuilder
        Entity = {
            EntityProofsConfigBuilder = require "@rec_lib.shared.class.entity.sh_entityProofsConfigBuilder",
        },

        ---@class RecLib.Shared.Class.Object
        ---@field ObjectConfigBuilder RecLib.Shared.Class.Object.ObjectConfigBuilder
        ---@field DoorConfigBuilder RecLib.Shared.Class.Object.DoorConfigBuilder
        Object = {
            ObjectConfigBuilder = require "@rec_lib.shared.class.object.sh_objectConfigBuilder",
            DoorConfigBuilder = require "@rec_lib.shared.class.object.sh_doorConfigBuilder",
        },

        ---@class RecLib.Shared.Class.Ped
        ---@field PedConfigBuilder RecLib.Shared.Class.Ped.PedConfigBuilder
        Ped = {
            PedConfigBuilder = require "@rec_lib.shared.class.ped.sh_pedConfigBuilder",
        },

        ---@class RecLib.Shared.Class.Vehicle
        ---@field VehicleConfigBuilder RecLib.Shared.Class.Vehicle.VehicleConfigBuilder
        Vehicle = {

            ---@class RecLib.Shared.Class.Vehicle.Skylift
            ---@field SkyliftConfigBuilder RecLib.Shared.Class.Vehicle.Skylift.SkyliftConfigBuilder
            Skylift = {
                SkyliftConfigBuilder = require "@rec_lib.shared.class.vehicle.skylift.sh_skyliftConfigBuilder",
            },

            VehicleConfigBuilder = require "@rec_lib.shared.class.vehicle.sh_vehicleConfigBuilder",
        },


        ---@class RecLib.Shared.Class.Zone
        ---@field ZoneConfigBuilder RecLib.Shared.Class.Zone.ZoneConfigBuilder
        ---@field BoxZoneConfigBuilder RecLib.Shared.Class.Zone.BoxZoneConfigBuilder
        ---@field SphereZoneConfigBuilder RecLib.Shared.Class.Zone.SphereZoneConfigBuilder
        ---@field PolyZoneConfigBuilder RecLib.Shared.Class.Zone.PolyZoneConfigBuilder
        Zone = {
            ZoneConfigBuilder = require "@rec_lib.shared.class.zone.sh_zoneConfigBuilder",
            BoxConfigBuilder = require "@rec_lib.shared.class.zone.sh_boxZoneConfigBuilder",
            SphereZoneConfigBuilder = require "@rec_lib.shared.class.zone.sh_sphereZoneConfigBuidler",
            PolyZoneConfigBuilder = require "@rec_lib.shared.class.zone.sh_polyZoneConfigBuilder",
        },

        ---@class RecLib.Shared.Class.Effect
        ---@field ParticleConfigBuilder RecLib.Shared.Class.Effect.ParticleConfigBuilder
        ---@field SoundConfigBuilder RecLib.Shared.Class.Effect.SoundConfigBuilder
        Effect = {
            ParticleConfigBuilder = require "@rec_lib.shared.class.effect.sh_particleConfigBuilder",
            SoundConfigBuilder = require "@rec_lib.shared.class.effect.sh_soundConfigBuilder",
        },
    },

    ---@type table<string, RecLib.Shared.Animation>
    Animations = require "@rec_lib.shared.sh_animations",

    ---@class RecLib.Shared.Enums
    Enums = require "@rec_lib.shared.sh_enums",

    ---@type RecLib.Shared.Config
    Config = require "@rec_lib.shared.sh_config",

    ---@type RecLib.Shared.Functions
    Functions = require "@rec_lib.shared.sh_functions",

    ---@type RecLib.Shared.Validator
    Validator = require "@rec_lib.shared.sh_validator",
}

return api