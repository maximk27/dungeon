class_name MouseController

enum MouseState { 
	IDLE,
	ANCHORED,
	DRAGGED,
}

var mouse_state := MouseState.IDLE
var anchor_position: Vector2

func parse_event(event: InputEvent, node: Node2D) -> MouseEvent:
	var res := MouseEvent.create_none()
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_position := node.get_local_mouse_position()
		if event.pressed:
			assert(mouse_state == MouseState.IDLE)
			anchor_position = mouse_position
			mouse_state = MouseState.ANCHORED
		else:
			# release
			match mouse_state:
					MouseState.ANCHORED:
						res = MouseEvent.create_clicked(anchor_position)
					MouseState.DRAGGED:
						res = MouseEvent.create_drag_completed(
							anchor_position,
							mouse_position
						)
			mouse_state = MouseState.IDLE
	elif event is InputEventMouseMotion and mouse_state != MouseState.IDLE:
		var mouse_position := node.get_local_mouse_position()
		if mouse_position.distance_to(anchor_position) < Config.DRAG_THRESHOLD:
			mouse_state = MouseState.ANCHORED
		else:
			mouse_state = MouseState.DRAGGED
			res = MouseEvent.create_dragging(
				anchor_position,
				mouse_position
			)

	return res
