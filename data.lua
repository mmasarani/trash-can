local modes = {"storage", "buffer", "requester"}

local trashCanItem = {
  type = "item",
  name = "trash-can",
  icon = "__base__/graphics/icons/infinity-chest.png",
  subgroup = "logistic-network",
  order = "b[storage]-z[trash-can]",
  place_result = "trash-can-storage",
  stack_size = 50
}

local trashCanRecipe = {
  type = "recipe",
  name = "trash-can",
  enabled = true,
  ingredients = {
    {type = "item", name = "storage-chest", amount = 1},
    {type = "item", name = "buffer-chest", amount = 1},
    {type = "item", name = "requester-chest", amount = 1}
  },
  results = {{type = "item", name = "trash-can", amount = 1}}
}

data:extend({trashCanItem, trashCanRecipe})

for _, mode in ipairs(modes) do
  local chest = table.deepcopy(data.raw["infinity-container"]["infinity-chest"])

  chest.name = "trash-can-" .. mode
  chest.gui_mode = "none"
  chest.logistic_mode = mode
  chest.erase_contents_when_mined = true
  chest.fast_replaceable_group = "trash-can"
  chest.minable = {mining_time = 0.2, result = "trash-can"}
  chest.flags = {"placeable-player", "player-creation"}

  if mode == "storage" then
    chest.max_logistic_slots = 1
  else 
    chest.max_logistic_slots = 100
  end

  data:extend({chest})
end