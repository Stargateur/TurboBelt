---@diagnostic disable-next-line: unknown-cast-variable
---@cast data.sap data.raw


recipe_turbo_transport_belt = data.sap["recipe"]["turbo-transport-belt"]
recipe_turbo_transport_belt.ingredients = {
  { type = "item",  name = "uranium-238",            amount = 5 },
  { type = "item",  name = "express-transport-belt", amount = 1 },
  { type = "fluid", name = "lubricant",              amount = 20 },
}
recipe_turbo_transport_belt.category = "crafting-with-fluid"
recipe_turbo_transport_belt.surface_conditions = nil

local recipe_turbo_underground_belt = data.sap["recipe"]["turbo-underground-belt"]
recipe_turbo_underground_belt.ingredients = {
  { type = "item",  name = "uranium-238",              amount = 40 },
  { type = "item",  name = "express-underground-belt", amount = 2 },
  { type = "fluid", name = "lubricant",                amount = 40 },
}
recipe_turbo_underground_belt.category = "crafting-with-fluid"
recipe_turbo_underground_belt.surface_conditions = nil

local recipe_turbo_splitter = data.sap["recipe"]["turbo-splitter"]
recipe_turbo_splitter.ingredients = {
  { type = "item",  name = "express-splitter", amount = 1 },
  { type = "item",  name = "uranium-238",      amount = 15 },
  { type = "item",  name = "processing-unit",  amount = 2 },
  { type = "fluid", name = "lubricant",        amount = 80 },
}
recipe_turbo_splitter.category = "crafting-with-fluid"
recipe_turbo_splitter.surface_conditions = nil

local recipe_turbo_loader = data.sap["recipe"]["turbo-loader"]
recipe_turbo_loader.ingredients = {
  { type = "item", name = "turbo-transport-belt", amount = 5 },
  { type = "item", name = "express-loader",       amount = 1 },
}
recipe_turbo_loader.category = "crafting-with-fluid"
recipe_turbo_loader.surface_conditions = nil

local technology_turbo_transport_belt = data.sap["technology"]["turbo-transport-belt"]
technology_turbo_transport_belt.prerequisites = { "utility-science-pack", "logistics-3", "uranium-processing" }
technology_turbo_transport_belt.unit = {
  count = 500,
  ingredients =
  {
    { "automation-science-pack", 1 },
    { "logistic-science-pack",   1 },
    { "chemical-science-pack",   1 },
    { "production-science-pack", 1 },
    { "utility-science-pack",    1 },
  },
  time = 60,
}

data:extend {
  recipe_turbo_transport_belt,
  recipe_turbo_underground_belt,
  recipe_turbo_splitter,
  recipe_turbo_loader,
  technology_turbo_transport_belt,

  data.sap["transport-belt"]["turbo-transport-belt"],
  data.sap["underground-belt"]["turbo-underground-belt"],
  data.sap["splitter"]["turbo-splitter"],
  data.sap["loader"]["turbo-loader"],

  data.sap["optimized-particle"]["turbo-splitter-metal-particle-medium"],
  data.sap["optimized-particle"]["turbo-splitter-metal-particle-big"],
  data.sap["optimized-particle"]["turbo-transport-belt-metal-particle-small"],
  data.sap["optimized-particle"]["turbo-transport-belt-metal-particle-medium"],
  data.sap["optimized-particle"]["turbo-transport-belt-mechanical-component-particle-medium"],
  data.sap["optimized-particle"]["turbo-underground-belt-metal-particle-small"],
  data.sap["optimized-particle"]["turbo-underground-belt-metal-particle-medium-green"],

  data.sap["explosion"]["turbo-transport-belt-explosion-base"],
  data.sap["explosion"]["turbo-transport-belt-explosion"],
  data.sap["explosion"]["turbo-underground-belt-explosion-base"],
  data.sap["explosion"]["turbo-underground-belt-explosion"],
  data.sap["explosion"]["turbo-splitter-explosion"],

  data.sap["corpse"]["turbo-transport-belt-remnants"],
  data.sap["corpse"]["turbo-splitter-remnants"],
  data.sap["corpse"]["turbo-underground-belt-remnants"],

  data.sap["item"]["turbo-transport-belt"],
  data.sap["item"]["turbo-underground-belt"],
  data.sap["item"]["turbo-splitter"],
  data.sap["item"]["turbo-loader"],
}

data.raw["item"]["turbo-transport-belt"].default_import_location = nil
data.raw["item"]["turbo-underground-belt"].default_import_location = nil
data.raw["item"]["turbo-splitter"].default_import_location = nil
data.raw["item"]["turbo-loader"].default_import_location = nil

data.raw["transport-belt"]["express-transport-belt"].next_upgrade = "turbo-transport-belt"
data.raw["underground-belt"]["express-underground-belt"].next_upgrade = "turbo-underground-belt"
data.raw["splitter"]["express-splitter"].next_upgrade = "turbo-splitter"

-- remove when sap is up to date
require("circuit-connector-sprites")

local turbo_splitter = data.raw["splitter"]["turbo-splitter"]
turbo_splitter.circuit_wire_max_distance = splitter_circuit_wire_max_distance
turbo_splitter.circuit_connector = circuit_connector_definitions["splitter"]
turbo_splitter.default_input_left_condition = { first = { type = "virtual", name = "signal-I" }, comparator = "<", second = 0 }
turbo_splitter.default_input_right_condition = { first = { type = "virtual", name = "signal-I" }, comparator = ">", second = 0 }
turbo_splitter.default_output_left_condition = { first = { type = "virtual", name = "signal-O" }, comparator = "<", second = 0 }
turbo_splitter.default_output_right_condition = { first = { type = "virtual", name = "signal-O" }, comparator = ">", second = 0 }

if mods["aai-loaders"] then
  local turbo_specs = {
    name = "turbo",
    transport_belt = "turbo-transport-belt",
    color = { 155, 182, 0 },
    fluid = "lubricant",
    fluid_per_minute = "0.25",
    technology = {
      prerequisites = { "turbo-transport-belt", "aai-express-loader", "processing-unit" },
      unit = {
        count = 500,
        ingredients = data.raw.technology["turbo-transport-belt"].unit.ingredients,
        time = 15
      }
    },
    recipe = {
      crafting_category = "crafting-with-fluid",
      ingredients = {
        { type = "item",  name = "turbo-transport-belt", amount = 1 },
        { type = "item",  name = "uranium-238",          amount = 30 },
        { type = "item",  name = "processing-unit",      amount = 5 },
        { type = "fluid", name = "lubricant",            amount = 50 }
      },
      energy_required = 2
    },
    unlubricated_recipe = {
      crafting_category = "crafting-with-fluid",
      ingredients = {
        { type = "item",  name = "turbo-transport-belt", amount = 1 },
        { type = "item",  name = "uranium-238",          amount = 300 },
        { type = "item",  name = "processing-unit",      amount = 50 },
        { type = "fluid", name = "lubricant",            amount = 500 }
      },
      energy_required = 10,
    }
  }

  if mods["aai-industry"] then
    turbo_specs.recipe.ingredients = {
      { type = "item",  name = "aai-express-loader", amount = 1 },
      { type = "item",  name = "uranium-238",        amount = 30 },
      { type = "item",  name = "processing-unit",    amount = 5 },
      { type = "fluid", name = "lubricant",          amount = 50 }
    }
    turbo_specs.unlubricated_recipe.ingredients = {
      { type = "item",  name = "aai-express-loader", amount = 1 },
      { type = "item",  name = "uranium-238",        amount = 300 },
      { type = "item",  name = "processing-unit",    amount = 50 },
      { type = "fluid", name = "lubricant",          amount = 500 }
    }
  end

  ---@diagnostic disable: undefined-global
  AAILoaders.make_tier(turbo_specs)
end

if mods["deadlock-beltboxes-loaders"] then
  -- add the upgrade for t3 only if space age is present and we're gonna be loading t4
  if data.raw["loader-1x1"]["express-transport-belt-loader"] then
    data.raw["loader-1x1"]["express-transport-belt-loader"].next_upgrade = "turbo-transport-belt-loader"
  end
  if data.raw.furnace["express-transport-belt-beltbox"] then
    data.raw.furnace["express-transport-belt-beltbox"].next_upgrade = "turbo-transport-belt-beltbox"
  end

  ---@diagnostic disable: undefined-global
  deadlock.add_tier({
    transport_belt      = "turbo-transport-belt",
    colour              = { r = 160, g = 190, b = 80 },
    underground_belt    = "turbo-underground-belt",
    splitter            = "turbo-splitter",
    technology          = "turbo-transport-belt",
    order               = "d",
    loader_ingredients  = {
      { name = "express-transport-belt-loader", type = "item",  amount = 1 },
      { name = "uranium-238",                   type = "item",  amount = 20 },
      { name = "lubricant",                     type = "fluid", amount = 20 },
    },
    loader_category     = "crafting-with-fluid",
    beltbox_ingredients = {
      { name = "express-transport-belt-beltbox", type = "item",  amount = 1 },
      { name = "uranium-238",                    type = "item",  amount = 15 },
      { name = "iron-gear-wheel",                type = "item",  amount = 15 },
      { name = "lubricant",                      type = "fluid", amount = 100 },
    },
    beltbox_category    = "crafting-with-fluid",
    beltbox_technology  = "deadlock-stacking-4",
  })
  if data.raw.technology["deadlock-stacking-4"] then
    table.insert(data.raw.technology["deadlock-stacking-4"].prerequisites, "deadlock-stacking-3")
  end
end

if mods["lane-balancers"] then
  ---@diagnostic disable: undefined-global
  lane_balancers_handle({
    prefix = "turbo-",
    tech = "turbo-transport-belt",
    previous_prefix = "express-",
    order = "d",
  })
end
