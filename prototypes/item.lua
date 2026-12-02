local sounds = require("__base__/prototypes/entity/sounds")
local item_sounds = require("__base__/prototypes/item_sounds")

data:extend
({
    {
        type = "capsule",
        name = "h3-poison-capsule-mk2",
        icon = "__h3-poison-capsule-mk2__/graphics/icons/h3-poison-capsule-mk2.png",
        capsule_action =
        {
            type = "throw",
            attack_parameters =
            {
                type = "projectile",
                activation_type = "throw",
                ammo_category = "capsule",
                cooldown = 30,
                projectile_creation_distance = 0.6,
                range = settings.startup["h3-poison-capsule-mk2-range"].value,
                ammo_type =
                {
                    target_type = "position",
                    action =
                    {
                        {
                            type = "direct",
                            action_delivery =
                            {
                                type = "projectile",
                                projectile = "h3-poison-capsule-mk2",
                                starting_speed = 0.3
                            }
                        },
                        {
                            type = "direct",
                            action_delivery =
                            {
                                type = "instant",
                                target_effects =
                                {
                                    {
                                        type = "play-sound",
                                        sound = sounds.throw_projectile
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        subgroup = "capsule",
        order = "c[poison-capsule-mk2]",
        inventory_move_sound = item_sounds.grenade_inventory_move,
        pick_sound = item_sounds.grenade_inventory_pickup,
        drop_sound = item_sounds.grenade_inventory_move,
        stack_size = 100,
        weight = 10 * kg
    },
})