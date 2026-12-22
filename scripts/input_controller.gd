class_name InputController


var mouse_controller := MouseController.new()

func parse_event(event: InputEvent, map_node: TileMapLayer) -> GameEvent:
	var res := GameEvent.create_none()

	if event.is_action_pressed("toggle_grid"):
		res = GameEvent.create_toggled_grid()
	else:
		var me := mouse_controller.parse_event(event, map_node)
		match me.type:
				MouseEvent.Type.DRAG_COMPLETED:
					res = GameEvent.create_cell_drag_completed(
						map_node.local_to_map(me.position1),
						map_node.local_to_map(me.position2)
					)
				MouseEvent.Type.DRAGGING:
					res = GameEvent.create_cell_dragging(
						map_node.local_to_map(me.position1),
						map_node.local_to_map(me.position2)
					)
				MouseEvent.Type.CLICKED:
					res = GameEvent.create_cell_clicked(
						map_node.local_to_map(me.position1)
					)
	return res
