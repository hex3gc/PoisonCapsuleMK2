if mods["space-age"] then
    data.raw["recipe"]["h3-poison-capsule-mk2"].ingredients = 
    {
        { type = "item", name = "poison-capsule", amount = 2 },
        { type = "item", name = "slowdown-capsule", amount = 2 },
        { type = "item", name = "jelly", amount = 10 },
        { type = "item", name = "carbon-fiber", amount = 3 }
    }
    data.raw["technology"]["h3-poison-capsule-mk2"].prerequisites = { "military-4", "carbon-fiber"}
    data.raw["technology"]["h3-poison-capsule-mk2"].unit =
    {
        count = 300,
        ingredients =
        {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "chemical-science-pack", 1 },
            { "space-science-pack", 1 },
            { "agricultural-science-pack", 1 }
        },
        time = 30
    }
end

if mods["MilitaryMK2SciencePack"] then
    data.raw["technology"]["h3-poison-capsule-mk2"].prerequisites = { "military-mk2-science-pack", "carbon-fiber" }
    data.raw["technology"]["h3-poison-capsule-mk2"].unit =
    {
        count = 300,
        ingredients =
        {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "chemical-science-pack", 1 },
            { "space-science-pack", 1 },
            { "military-mk2-science-pack", 1 },
            { "agricultural-science-pack", 1 }
        },
        time = 30
    }
end
