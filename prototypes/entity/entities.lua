local util = require("util")
local sounds = require("__base__/prototypes/entity/sounds")

data:extend
({
    {
        name = "h3-poison-cloud-mk2",
        type = "smoke-with-trigger",
        flags = { "not-on-map" },
        hidden = true,
        show_when_smoke_off = true,
        particle_count = 16,
        particle_spread = { 3.6 * 1.05, 3.6 * 0.6 * 1.05 },
        particle_distance_scale_factor = 0.5,
        particle_scale_factor = { 1, 0.707 },
        wave_speed = { 1 / 80, 1 / 60 },
        wave_distance = { 0.3, 0.2 },
        spread_duration_variation = 20,
        particle_duration_variation = 60 * 3,
        render_layer = "object",

        affected_by_wind = false,
        cyclic = true,
        duration = 60 * 20,
        fade_away_duration = 2 * 60,
        spread_duration = 20,
        color = { 0.239, 0.875, 0.992, 0.690 }, -- #3ddffdb0,

        animation =
        {
            width = 152,
            height = 120,
            line_length = 5,
            frame_count = 60,
            shift = { -0.53125, -0.4375 },
            priority = "high",
            animation_speed = 0.25,
            filename = "__base__/graphics/entity/smoke/smoke.png",
            flags = { "smoke" }
        },

        created_effect =
        {
            {
                type = "cluster",
                cluster_count = 8,
                distance = settings.startup["h3-poison-capsule-mk2-radius"].value / 3,
                distance_deviation = 5,
                action_delivery =
                {
                    type = "instant",
                    target_effects =
                    {
                        {
                            type = "create-smoke",
                            show_in_tooltip = false,
                            entity_name = "poison-cloud-visual-dummy",
                            initial_height = 0
                        },
                        {
                            type = "play-sound",
                            sound = sounds.poison_capsule_explosion
                        }
                    }
                }
            },
            {
                type = "cluster",
                cluster_count = 10,
                distance = ((settings.startup["h3-poison-capsule-mk2-radius"].value / 3) * 2) * 1.1,
                distance_deviation = 2,
                action_delivery =
                {
                    type = "instant",
                    target_effects =
                    {
                        {
                            type = "create-smoke",
                            show_in_tooltip = false,
                            entity_name = "poison-cloud-visual-dummy",
                            initial_height = 0
                        }
                    }
                }
            },
            {
                type = "cluster",
                cluster_count = 12,
                distance = settings.startup["h3-poison-capsule-mk2-radius"].value * 1.1,
                distance_deviation = 2,
                action_delivery =
                {
                    type = "instant",
                    target_effects =
                    {
                        {
                            type = "create-smoke",
                            show_in_tooltip = false,
                            entity_name = "poison-cloud-visual-dummy",
                            initial_height = 0
                        }
                    }
                }
            }
        },
        action =
        {
            type = "direct",
            action_delivery =
            {
                type = "instant",
                target_effects =
                {
                    type = "nested-result",
                    action =
                    {
                        type = "area",
                        radius = settings.startup["h3-poison-capsule-mk2-radius"].value,
                        entity_flags = { "breaths-air" },
                        action_delivery =
                        {
                            type = "instant",
                            target_effects =
                            {
                                {
                                    type = "damage",
                                    damage = { amount = settings.startup["h3-poison-capsule-mk2-damage"].value, type = "poison" }
                                },
                                {
                                    type = "create-sticker",
                                    sticker = "h3-poison-capsule-mk2-slowdown-sticker",
                                    show_in_tooltip = true
                                }
                            }
                        }
                    }
                }
            }
        },
        action_cooldown = 30
    },

    {
        type = "sticker",
        name = "h3-poison-capsule-mk2-slowdown-sticker",
        hidden = true,
        animation =
        {
            filename = "__base__/graphics/entity/slowdown-sticker/slowdown-sticker.png",
            line_length = 5,
            width = 42,
            height = 48,
            frame_count = 50,
            animation_speed = 0.5,
            tint = { 0.239, 0.875, 0.992, 0.690 },
            shift = util.by_pixel(2, -0.5),
            scale = 0.5
        },
        duration_in_ticks = 30 * 5,
        target_movement_modifier = settings.startup["h3-poison-capsule-mk2-slowdown"].value
    },
})