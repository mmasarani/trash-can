


local function getFilterItems()
  local logisticType = settings.startup["trash-can-logistic-type-dropdown"].value
  local items = {}

  if logisticType == "storage" then
    local filter = entity.get_filter(1)

    if filter and filter.name then
      table.insert(items, filter.name)
    end

    return items
  end
end

local function setupTrashCan(event)
  local entity = event.entity
  
  if entity and entity.valid and entity.name == "trash-can" then
    local items = getFilterItems()
    entity.remove_unfiltered_items = true
  end
end

script.on_event({
  defines.events.on_built_entity,
  defines.events.on_robot_built_entity,
  defines.events.script_raised_built,
  defines.events.script_raised_revive
}, setupTrashCan, {{filter = "name", name = "trash-can"}})

script.on_event({
  defines.events.on_gui_closed
})