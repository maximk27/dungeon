class_name ClickDragTracker

enum State { 
	IDLE,
	ANCHORED,
	DRAGGED,
}


class ActionState:
	var action: StringName
	var state := State.IDLE
	var anchor_position: Vector2

	func _init(p_action: StringName) -> void:
		self.action = p_action


var action_states: Dictionary[StringName, ActionState]

# returns false if already exists
# registers an input map action to be tracked
func register_action(action: StringName) -> bool:
	assert(InputMap.has_action(action), "not in input map: " + action)
	if action in self.action_states:
		return false
	self.action_states[action] = ActionState.new(action)
	return true

# updates every tracked action
# if several produce an event at once, the first registered one is reported
func parse_event(event: InputEvent, node: Node2D) -> ClickDragEvent:
	var res := ClickDragEvent.create_none()
	for s: ActionState in self.action_states.values():
		var me := _parse_event_for_action(s, event, node)
		if res.type == ClickDragEvent.Type.NONE:
			res = me
	return res


# ========================================================================
# HELPER
# ========================================================================
func _parse_event_for_action(s: ActionState, event: InputEvent, node: Node2D) -> ClickDragEvent:
	var res := ClickDragEvent.create_none()
	if event.is_action_pressed(s.action):
		# always restart, a release can be missed
		s.anchor_position = node.get_local_mouse_position()
		s.state = State.ANCHORED
	elif event.is_action_released(s.action):
		match s.state:
				State.ANCHORED:
					res = ClickDragEvent.create_clicked(
						s.anchor_position,
						s.action
					)
				State.DRAGGED:
					res = ClickDragEvent.create_drag_completed(
						s.anchor_position,
						node.get_local_mouse_position(),
						s.action
					)
		s.state = State.IDLE
	elif event is InputEventMouseMotion and s.state != State.IDLE:
		var mouse_position := node.get_local_mouse_position()
		if mouse_position.distance_to(s.anchor_position) < Config.DRAG_THRESHOLD:
			s.state = State.ANCHORED
		else:
			s.state = State.DRAGGED
			res = ClickDragEvent.create_dragging(
				s.anchor_position,
				mouse_position,
				s.action
			)

	return res
