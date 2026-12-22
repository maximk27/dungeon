class_name MouseController

enum State { 
	IDLE,
	ANCHORED,
	DRAGGED,
}


class ButtonState:
	var button: MouseButton
	var state := State.IDLE
	var anchor_position: Vector2

	func _init(p_button: MouseButton) -> void:
		self.button = p_button


var button_states: Dictionary[MouseButton, ButtonState];

# returns false if already exists
# registers to be tracked
func register_button(button: MouseButton) -> bool:
	if button in self.button_states:
		return false
	self.button_states[button] = ButtonState.new(button)
	return true

func parse_event(event: InputEvent, node: Node2D) -> MouseEvent:
	var res := MouseEvent.create_none()
	if event is InputEventMouseButton:
		if event.button_index in self.button_states:
			res = _parse_event_for_button(self.button_states[event.button_index], event, node)
	elif event is InputEventMouseMotion:
		# motion has no button_index, so update every tracked button
		# if several are dragging at once, the first registered one is reported
		for bs: ButtonState in self.button_states.values():
			var me := _parse_event_for_button(bs, event, node)
			if res.type == MouseEvent.Type.NONE:
				res = me
	return res


# ========================================================================
# HELPER
# ========================================================================
func _parse_event_for_button(bs: ButtonState, event: InputEvent, node: Node2D) -> MouseEvent:
	var res := MouseEvent.create_none()
	if event is InputEventMouseButton and event.button_index == bs.button:
		var mouse_position := node.get_local_mouse_position()
		if event.pressed:
			assert(bs.state == State.IDLE)
			bs.anchor_position = mouse_position
			bs.state = State.ANCHORED
		else:
			# release
			match bs.state:
					State.ANCHORED:
						res = MouseEvent.create_clicked(
							bs.anchor_position,
							bs.button
						)
					State.DRAGGED:
						res = MouseEvent.create_drag_completed(
							bs.anchor_position,
							mouse_position,
							bs.button
						)
			bs.state = State.IDLE
	elif event is InputEventMouseMotion and bs.state != State.IDLE:
		var mouse_position := node.get_local_mouse_position()
		if mouse_position.distance_to(bs.anchor_position) < Config.DRAG_THRESHOLD:
			bs.state = State.ANCHORED
		else:
			bs.state = State.DRAGGED
			res = MouseEvent.create_dragging(
				bs.anchor_position,
				mouse_position,
				bs.button
			)

	return res
