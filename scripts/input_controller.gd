class_name InputController

# where -1 means invalid start cell
var prev_mouse_cell: Vector2i = Vector2i(-1,-1)

func parse_event(event: InputEvent, map_node: TileMapLayer) -> GameEvent:
	if event is InputEventKey:
		if event.is_action_pressed("toggle_grid"):
			return GameEvent.create_toggle_grid()
	elif event is InputEventMouseButton:
		var local := map_node.to_local(map_node.get_global_mouse_position())
		var cell := map_node.local_to_map(local)
		# if event.pressed:
		# 	self.prev_mouse_cell = cell
		# else:
		# 	if self.prev_mouse
			

		print(event.pressed)
		print(cell)
		print()

	return GameEvent.create_none()


	# return _create_move_entity_cell()
	# 	print("Mouse Click/Unclick at: ", event.position)
	# 	print("global", get_local_mouse_position())
	# 	print("local", get_local_mouse_position())
	# 
	# return 


