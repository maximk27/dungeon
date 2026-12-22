class_name InputController


# names from Project Settings -> Input Map
const ACTION_TOGGLE_GRID := &"toggle_grid"
const ACTION_MOUSE_PRIMARY := &"primary"
const ACTION_MOUSE_SECONDARY := &"secondary"

var click_drag_tracker := ClickDragTracker.new()

func _init() -> void:
	click_drag_tracker.register_action(ACTION_MOUSE_PRIMARY)
	click_drag_tracker.register_action(ACTION_MOUSE_SECONDARY)


func parse_event(event: InputEvent, map_node: TileMapLayer) -> GameEvent:
	if event.is_action_pressed(ACTION_TOGGLE_GRID):
		return GameEvent.create_toggled_grid()
	else:
		var me: = click_drag_tracker.parse_event(event, map_node)
		match me.type:
				ClickDragEvent.Type.DRAG_COMPLETED:
					return GameEvent.create_cell_drag_completed(
						map_node.local_to_map(me.position1),
						map_node.local_to_map(me.position2)
					)
				ClickDragEvent.Type.DRAGGING:
					return GameEvent.create_cell_dragging(
						map_node.local_to_map(me.position1),
						map_node.local_to_map(me.position2)
					)
				ClickDragEvent.Type.CLICKED:
					return GameEvent.create_cell_clicked(
						map_node.local_to_map(me.position1)
					)
	return GameEvent.create_none()
