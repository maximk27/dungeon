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
		res = GameEvent.create_toggle_grid()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos := map_node.get_local_mouse_position()
		if event.pressed:
			assert(mouse_state == MouseState.IDLE)
			anchor_position = mouse_pos
			mouse_state = MouseState.ANCHORED
		else:
			# release
			var anchor_coords := map_node.local_to_map(anchor_position)
			var release_coords := map_node.local_to_map(mouse_pos)
			match mouse_state:
					MouseState.ANCHORED:
						res = GameEvent.create_cell_click(anchor_coords)
					MouseState.DRAGGED:
						res = GameEvent.create_cell_drag(anchor_coords, release_coords)
			mouse_state = MouseState.IDLE
	elif event is InputEventMouseMotion and mouse_state != MouseState.IDLE:
		var mouse_pos := map_node.get_local_mouse_position()
		if mouse_pos.distance_to(anchor_position) < Config.DRAG_THRESHOLD:
			mouse_state = MouseState.ANCHORED
		else:
			mouse_state = MouseState.DRAGGED

	return res
