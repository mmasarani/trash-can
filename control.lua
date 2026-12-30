local modes = {"storage", "buffer", "requester"}
local modeIndex = {storage = 1, buffer = 2, requester = 3}
local prefix = "trash-can-"
local guiName = "mode-frame"
local eventFilter = {{filter = "name", name = "trash-can"}}

local function isTrashCan(entity) 
  return entity and entity.valid and entity.name:sub(1, #prefix) == prefix
end

local function setupTrashCan(entity)
  if not isTrashCan(entity) then return end

   storage.trashCans = storage.trashCans or {}
   storage.trashCans[entity.unit_number] = entity
end

script.on_event(defines.events.on_built_entity, function (event)
  setupTrashCan(event.entity)
end, eventFilter)
script.on_event(defines.events.on_robot_built_entity, function (event)
  setupTrashCan(event.entity)
end, eventFilter)
script.on_event(defines.events.script_raised_built, function (event)
  setupTrashCan(event.entity)
end, eventFilter)
script.on_event(defines.events.script_raised_revive, function (event)
  setupTrashCan(event.entity)
end, eventFilter)

local function removeGui(player)
  if player.gui.relative[guiName] then
    player.gui.relative[guiName].destroy()
  end
end

local function buildGui(player, entity)
  removeGui(player)

  local currentMode = entity.name:sub(#prefix + 1)
  local frame = player.gui.relative.add({
    type = "frame",
    name = guiName,
    caption = "Logistic Mode",
    direction = "vertical",
    anchor = {
      gui = defines.relative_gui_type.container_gui,
      position = defines.relative_gui_position.right
    }
  })

  frame.add({
    type = "drop-down",
    name = "trash-can-mode-dropdown",
    items=  {"Storage", "Buffer", "Requester"},
    selected_index = modeIndex[currentMode] or 1
  })
end

script.on_event(defines.events.on_gui_opened, function(event)
  local player = game.get_player(event.player_index)

  if not player then return end

  if isTrashCan(event.entity) then
    buildGui(player, event.entity)
  else
    removeGui(player)
  end
end)

script.on_event(defines.events.on_gui_closed, function(event)
  local player = game.get_player(event.player_index)

  if player then
    removeGui(player)
  end
end)

script.on_event(defines.events.on_gui_selection_state_changed, function(event)
  if event.element.name ~= "trash-can-mode-dropdown" then return end

  local player = game.get_player(event.player_index)
  local entity = player and player.opened

  if not (player and isTrashCan(entity)) then return end

  local targetMode = modes[event.element.selected_index]
  local targetName = prefix .. targetMode

  if entity.name == targetName then return end
  
  storage.trashCans[entity.unit_number] = nil

  local newEntity = entity.surface.create_entity({
    name = targetName,
    position = entity.position,
    force = entity.force,
    fast_replace = true,
    spill = false,
    create_build_effect_smoke = false
  })

  if newEntity then
    setupTrashCan(newEntity)
    player.opened = newEntity
  end
end)

local function getFilterItems(entity)
  local items = {}

  if entity.name == "trash-can-storage" then
    local filterItem = entity.storage_filter

    if filterItem then
      items[filterItem] = true
    end
  else
    local point = entity.get_logistic_point(defines.logistic_member_index.logistic_container)

    if point then
      for i = 1, point.sections_count do
        local section = point.get_section(i)

        if section and section.active then
          for _, filter in ipairs(section.filters) do
            local value = filter.value
            local itemName = nil

            if type(value) == "string" then
              itemName = value
            elseif type(value) == "table" then
              itemName = value.name
            end

            if itemName then
              items[itemName] = true
            end
          end
        end
      end
    end
  end

    return items
end

local function emptyTrashCan(entity)
  if not isTrashCan(entity) then return end

  local filters = getFilterItems(entity)

  local trashInventory = entity.get_inventory(defines.inventory.chest)

  if not trashInventory then return end

  for itemName, _ in pairs(filters) do 
    local count = trashInventory.get_item_count(itemName)

    if count > 0 then
      trashInventory.remove({name = itemName, count = count})
    end
  end
end

script.on_nth_tick(3600, function(event)
  if not storage.trashCans then return end

  for unitNumber, entity in pairs(storage.trashCans) do
    if entity and entity.valid then
      emptyTrashCan(entity)
    else
      storage.trashCans[unitNumber] = nil
    end
  end
end)

script.on_init(function()
  storage.trashCans = {}

  for _, surface in pairs(game.surfaces) do 
    local entities = surface.find_entities_filtered({
      name = {"trash-can-storage", "trash-can-buffer", "trash-can-requester"}
    })

    for _, entity in pairs(entities) do 
      setupTrashCan(entity)
    end
  end
end)