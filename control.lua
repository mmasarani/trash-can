local function setupTrashCan(event)
  local entity = event.entity
  
  if entity and entity.valid and entity.name == "trash-can" then
    if not entity.get_filter(1) then
      entity.set_filter(1, {name = "wood"})
    end

    entity.remove_unfiltered_items = true
  end
end

script.on_event({
  defines.events.on_built_entity,
  defines.events.on_robot_built_entity,
  defines.events.script_raised_built,
  defines.events.script_raised_revive
}, setupTrashCan)