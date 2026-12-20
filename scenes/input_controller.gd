extends Node

signal toggled_grid;

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.is_action_pressed("toggle_grid"):
			toggled_grid.emit();
