class_name InputController

enum MouseState { 
	IDLE,
	ANCHORED,
	DRAGGED,
}

var mouse_state := MouseState.IDLE
var anchor_position: Vector2

func parse_event(event: InputEvent, map_node: TileMapLayer) -> GameEvent:
	var res := GameEvent.create_none()

	if event.is_action_pressed("toggle_grid"):
		res = GameEvent.create_toggled_grid()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_position := map_node.get_local_mouse_position()
		if event.pressed:
			assert(mouse_state == MouseState.IDLE)
			anchor_position = mouse_position
			mouse_state = MouseState.ANCHORED
		else:
			# release
			match mouse_state:
					MouseState.ANCHORED:
						res = GameEvent.create_cell_clicked(
							map_node.local_to_map(anchor_position)
						)
					MouseState.DRAGGED:
						res = GameEvent.create_cell_drag_completed(
							map_node.local_to_map(anchor_position),
							map_node.local_to_map(mouse_position)
						)
			mouse_state = MouseState.IDLE
	elif event is InputEventMouseMotion and mouse_state != MouseState.IDLE:
		var mouse_position := map_node.get_local_mouse_position()
		if mouse_position.distance_to(anchor_position) < Config.DRAG_THRESHOLD:
			mouse_state = MouseState.ANCHORED
		else:
			mouse_state = MouseState.DRAGGED
			res = GameEvent.create_cell_dragging(
				map_node.local_to_map(anchor_position),
				map_node.local_to_map(mouse_position)
			)

	return res
