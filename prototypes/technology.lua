data:extend
({
    {
        type = "technology",
        name = "h3-poison-capsule-mk2",
        icon = "__h3-poison-capsule-mk2__/graphics/technology/h3-poison-capsule-mk2.png",
        icon_size = 256,
        effects =
        {
            {
                type = "unlock-recipe",
                recipe = "h3-poison-capsule-mk2"
            }
        },
        unit =
        {
            count = 300,
            ingredients =
            {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 },
                { "military-science-pack", 1 },
                { "chemical-science-pack", 1 },
                { "utility-science-pack", 1 }
            },
            time = 30
        },
        prerequisites = { "military-4" }
    },
})