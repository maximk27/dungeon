class_name InputController

enum MouseState { 
	IDLE,
	ANCHORED,
	DRAGGED,
}


var mouse_state := MouseState.IDLE
var anchor_position: Vector2;

func parse_event(event: InputEvent, map_node: TileMapLayer) -> GameEvent:
	var res := GameEvent.create_none()

	if event is InputEventKey:
		if event.is_action_pressed("toggle_grid"):
			res = GameEvent.create_toggle_grid()
	elif event is InputEventMouseButton:
		var position = map_node.get_global_mouse_position()
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				assert(mouse_state == MouseState.IDLE)
				anchor_position = position
				mouse_state = MouseState.ANCHORED
			else:
				# release
				var anchor_coords := map_node.local_to_map(anchor_position)
				var release_coords := map_node.local_to_map(position)
				match mouse_state:
						MouseState.IDLE:
							pass
						MouseState.ANCHORED:
							# click
							res = GameEvent.create_cell_click(anchor_coords)
						MouseState.DRAGGED:
							# drag
							res = GameEvent.create_cell_drag(anchor_coords, release_coords)
				mouse_state = MouseState.IDLE

	elif event is InputEventMouseMotion:
		var position = map_node.get_global_mouse_position()
		if mouse_state != MouseState.IDLE:
			if position.distance_to(anchor_position) < Config.DRAG_THRESHOLD:
				mouse_state = MouseState.ANCHORED
			else:
				mouse_state = MouseState.DRAGGED

	return res

