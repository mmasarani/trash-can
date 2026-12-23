local trashCan = table.deepcopy(data.raw["infinity-container"]["infinity-chest"])
trashCan.name = "trash-can"
trashCan.minable = {mining_time = 0.2, result = "trash-can"}
trashCan.gui_mode = "none"
trashCan.logistic_mode = "storage"
trashCan.max_logistic_slots = 30

trashCan.flags = {"placeable-player", "player-creation"}

local trashCanItem = {
  type = "item",
  name = "trash-can",
  icon = "__base__/graphics/icons/infinity-chest.png",
  subgroup = "logistic-network",
  order = "b[storage]-z[trash-can]",
  place_result = "trash-can",
  stack_size = 50
}

local trashCanRecipe = {
  type = "recipe",
  name = "trash-can",
  enabled = false,
  ingredients = {
    {type = "item", name = "steel-chest", amount = 1},
    {type = "item", name = "advanced-circuit", amount = 5}
  },
  results = {{type = "item", name = "trash-can", amount = 1}}
}

data:extend({trashCan, trashCanItem, trashCanRecipe})