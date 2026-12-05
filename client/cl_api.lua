

---@class RecLib.Client.API
local api = {

    ---@class RecLib.Client.API.Class
    Class = {

        ---@class RecLib.Client.API.Class._Core
        ---@field HeartBeat RecLib.Client.Class._Core.Heartbeat
        ---@field HeartBeatConfigBuilder RecLib.Client.Class._Core.HeartbeatConfigBuilder
        ---@field TickManager RecLib.Client.Class._Core.TickManager
        ---@field TickManagerConfigBuilder RecLib.Client.Class._Core.TickManagerConfigBuilder
        _Core = {
            HeartBeat = require "@rec_lib.client.class._core.cl_heartBeat",
            HeartBeatConfigBuilder = require "@rec_lib.client.class._core.cl_heartBeatConfigBuilder",
            TickManager = require "@rec_lib.client.class._core.cl_tickManager",
            TickManagerConfigBuilder = require "@rec_lib.client.class._core.cl_tickManagerConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Handler
        ---@field HandlerBuilder RecLib.Client.Class.Handler.HandlerBuilder
        Handler = {
            HandlerBuilder = require "@rec_lib.client.class.handler.cl_handlerBuilder",
        },

        ---@class RecLib.Client.API.Class.Manager
        ---@field BlipManager RecLib.Client.Class.Manager.BlipManager,
        ---@field BlipManagerConfigBuilder RecLib.Client.Class.Manager.BlipManagerConfigBuilder
        ---@field EntityManager RecLib.Client.Class.Manager.EntityManager
        ---@field EntityManagerConfigBuilder RecLib.Client.Class.Manager.EntityManagerConfigBuilder
        ---@field SessionManager RecLib.Client.Class.Manager.SessionManager
        ---@field SessionManagerConfigBuilder RecLib.Client.Class.Manager.SessionManagerConfigBuilder
        ---@field ZoneManager RecLib.Client.Class.Manager.ZoneManager
        ---@field ZoneManagerConfigBuilder RecLib.Client.Class.Manager.ZoneManagerConfigBuilder
        Manager = {
            BlipManager = require "@rec_lib.client.class.manager.cl_blipManager",
            BlipManagerConfigBuilder = require "@rec_lib.client.class.manager.cl_blipManagerConfigBuilder",
            EntityManager = require "@rec_lib.client.class.manager.cl_entityManager",
            EntityManagerConfigBuilder = require "@rec_lib.client.class.manager.cl_entityManagerConfigBuilder",
            SessionManager = require "@rec_lib.client.class.manager.cl_sessionManager",
            SessionManagerConfigBuilder = require "@rec_lib.client.class.manager.cl_sessionManagerConfigBuilder",
            ZoneManager = require "@rec_lib.client.class.manager.cl_zoneManager",
            ZoneManagerConfigBuilder = require "@rec_lib.client.class.manager.cl_zoneManagerConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Animation
        ---@field AnimationScene RecLib.Client.Class.Animation.AnimationScene
        ---@field AnimationSceneConfigBuilder RecLib.Client.Class.Animation.AnimationSceneConfigBuilder
        Animation = {

            Manager = {

                ---@type RecLib.Client.Class.Animation.Manager.AnimationSceneManager
                AnimationSceneManager = require "@rec_lib.client.class.animation.manager.cl_animationSceneManager",

                ---@type RecLib.Client.Class.Animation.Manager.AnimationSceneManagerConfigBuilder
                AnimationSceneManagerConfigBuilder = require "@rec_lib.client.class.animation.manager.cl_animationSceneManagerConfigBuilder",
            },

            ---@type RecLib.Client.Class.Animation.AnimationScene
            AnimationScene = require "@rec_lib.client.class.animation.cl_animationScene",

            ---@type RecLib.Client.Class.Animation.AnimationSceneConfigBuilder
            AnimationSceneConfigBuilder = require "@rec_lib.client.class.animation.cl_animationSceneConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Blip
        ---@field Blip RecLib.Client.Class.Blip.Blip
        ---@field BlipConfigBuilder RecLib.Client.Class.Blip.BlipConfigBuilder
        Blip = {
            Blip = require "@rec_lib.client.class.blip.cl_blip",
            BlipConfigBuilder = require "@rec_lib.client.class.blip.cl_blipConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Cutscene
        ---@field Cutscene RecLib.Client.Class.Cutscene.Cutscene
        ---@field CutsceneConfigBuilder RecLib.Client.Class.Cutscene.CutsceneConfigBuilder
        Cutscene = {
            Cutscene = require "@rec_lib.client.class.cutscene.cl_cutscene",
            CutsceneConfigBuilder = require "@rec_lib.client.class.cutscene.cl_cutsceneConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Effect
        ---@field Particle RecLib.Client.Class.Effect.Particle
        ---@field Sound RecLib.Client.Class.Effect.Sound
        Effect = {
            Particle = require "@rec_lib.client.class.effect.cl_particle",
            Sound = require "@rec_lib.client.class.effect.cl_sound",
        },

        ---@class RecLib.Client.API.Class.Marker
        ---@field Marker RecLib.Client.Class.Marker.Marker
        ---@field MarkerConfigBuilder RecLib.Client.Class.Marker.MarkerConfigBuilder
        Marker = {

            ---@class RecLib.Client.API.Class.Marker.Managers
            ---@field StaticMarkerManager RecLib.Client.Class.Marker.Managers.StaticMarkerManager
            ---@field DynamicMarkerManager RecLib.Client.Class.Marker.Managers.DynamicMarkerManager
            Manager = {
                StaticMarkerManager = require "@rec_lib.client.class.marker.managers.cl_staticMarkerManager",
                DynamicMarkerManager = require "@rec_lib.client.class.marker.managers.cl_dynamicMarkerManager",
            },

            Marker = require "@rec_lib.client.class.marker.cl_marker",
            MarkerConfigBuilder = require "@rec_lib.client.class.marker.cl_markerConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Object
        ---@field Object RecLib.Client.Class.Object.Object
        ---@field Door RecLib.Client.Class.Object.Door
        Object = {
            Object = require "@rec_lib.client.class.object.cl_object",
            Door = require "@rec_lib.client.class.object.cl_door",
        },

        ---@class RecLib.Client.API.Class.Ped
        ---@field Ped RecLib.Client.Class.Ped.Ped
        Ped = {

            ---@class RecLib.Client.API.Class.Ped.Manager
            ---@field PedManager RecLib.Client.Class.Ped.Manager.PedManager
            ---@field PedManagerConfigBuilder RecLib.Client.Class.Ped.Manager.PedManagerConfigBuilder
            Manager = {
                PedManager = require "@rec_lib.client.class.ped.manager.cl_pedManager",
                PedManagerConfigBuilder = require "@rec_lib.client.class.ped.manager.cl_pedManagerConfigBuilder",
            },

            Ped = require "@rec_lib.client.class.ped.cl_ped",
            PedGroupController = require "@rec_lib.client.class.ped.cl_pedGroupController",
            PedGroupControllerBuilder = require "@rec_lib.client.class.ped.cl_pedGroupControllerConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Target
        ---@field OxTargetConfigBuilder RecLib.Client.Class.Target.OX.OXTargetConfigBuilder
        ---@field QbTargetConfigBuilder RecLib.Client.Class.Target.QB.QBTargetConfigBuilder
        Target = {

            ---@class RecLib.Client.API.Class.Target.Ox
            ---@field OxTargetConfigBuilder RecLib.Client.Class.Target.OX.OXTargetConfigBuilder
            Ox = {
                OxTargetConfigBuilder = require "@rec_lib.client.class.target.ox.cl_oxTargetConfigBuilder",
            },

            ---@class RecLib.Client.API.Class.Target.Qb
            ---@field QbTargetConfigBuilder RecLib.Client.Class.Target.QB.QBTargetConfigBuilder
            Qb = {
                QbTargetConfigBuilder = require "@rec_lib.client.class.target.qb.cl_qbTargetConfigBuilder",
            },
        },

        ---@class RecLib.Client.API.Class.UI
        ---@field HelpText RecLib.Client.Class.UI.HelpText
        ---@field HelpTextConfigBuilder RecLib.Client.Class.UI.HelpTextConfigBuilder
        ---@field Scaleform RecLib.Client.Class.UI.Scaleform
        ---@field ScaleformConfigBuilder RecLib.Client.Class.UI.ScaleformConfigBuilder
        ---@field Subtitle RecLib.Client.Class.UI.Subtitle
        ---@field SubtitleConfigBuilder RecLib.Client.Class.UI.SubtitleConfigBuilder
        ---@field Menu RecLib.Client.Class.UI.Menu
        ---@field MenuConfigBuilder RecLib.Client.Class.UI.MenuConfigBuilder
        ---@field MenuItemConfigBuilder RecLib.Client.Class.UI.MenuItemConfigBuilder
        UI = {

            Menu = require "@rec_lib.client.class.ui.cl_menu",
            MenuConfigBuilder = require "@rec_lib.client.class.ui.cl_menuConfigBuilder",
            MenuItemConfigBuilder = require "@rec_lib.client.class.ui.cl_menuItemConfigBuilder",

            -- ---@class RecLib.Client.API.Class.UI.Managers
            -- ---@field HelpTextManager RecLib.Client.Class.UI.Managers.HelpTextManager
            -- ---@field ScaleformManager ui.manager
            -- Managers = {
            --     HelpTextManager = require "@rec_lib.client.class.ui.managers.cl_helpTextManager",
            --     ScaleformManager = require "@rec_lib.client.class.ui.managers.cl_scaleformManager",
            -- },

            HelpText = require "@rec_lib.client.class.ui.cl_helpText",
            HelpTextConfigBuilder = require "@rec_lib.client.class.ui.cl_helpTextConfigBuilder",
            Scaleform = require "@rec_lib.client.class.ui.cl_scaleform",
            ScaleformConfigBuilder = require "@rec_lib.client.class.ui.cl_scaleformConfigBuilder",
            Subtitle = require "@rec_lib.client.class.ui.cl_subtitle",
            SubtitleConfigBuilder = require "@rec_lib.client.class.ui.cl_subtitleConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Vehicle
        ---@field Vehicle RecLib.Client.Class.Vehicle.Vehicle
        ---@field VhicleConfigBuilder RecLib.Shared.Class.Vehicle.VehicleConfigBuilder
        Vehicle = {

            ---@class RecLib.Client.API.Class.Vehicle.Skylift
            ---@field Skylift RecLib.Client.Class.Vehicle.Skylift.Skylift
            Skylift = {
                Skylift = require "@rec_lib.client.class.vehicle.skylift.cl_skylift",
            },

            Vehicle = require "@rec_lib.client.class.vehicle.cl_vehicle",
            VehicleModsConfigBuilder = require "@rec_lib.client.class.vehicle.cl_vehicleModsConfigBuilder",
        },

        ---@class RecLib.Client.API.Class.Zone
        ---@field Zone RecLib.Client.Class.Zone.Zone
        Zone = {
            Zone = require "@rec_lib.client.class.zone.cl_zone",
        },

        ---@class RecLib.Client.API.Class.Camera
        ---@field Camera RecLib.Client.Class.Camera.Camera
        ---@field CameraConfigBuilder RecLib.Client.Class.Camera.CameraConfigBuilder
        Camera = {

            ---@class RecLib.Client.API.Class.Camera.Manager
            ---@field CameraManager RecLib.Client.Class.Camera.CameraManager
            ---@field CameraManagerConfigBuilder RecLib.Client.Class.Camera.CameraManagerConfigBuilder
            Manager = {
                CameraManager = require "@rec_lib.client.class.camera.cl_cameraManager",
                CameraManagerConfigBuilder = require "@rec_lib.client.class.camera.cl_cameraManagerConfigBuilder",
            },

            Camera = require "@rec_lib.client.class.camera.cl_camera",
            CameraConfigBuilder = require "@rec_lib.client.class.camera.cl_cameraConfigBuilder"
        },
    },

    ---@type RecLib.Client.Functions
    Function = require "@rec_lib.client.cl_functions",
}

return api