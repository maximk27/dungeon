extends Node2D

@export var color := Color(0, 0, 0, 1)

func _draw() -> void:
	var s := Config.TILE_SIZE
	var w := Config.M * s
	var h := Config.N * s
	for c in Config.M + 1:
		draw_line(Vector2(c * s, 0), Vector2(c * s, h), color)
	for r in Config.N + 1:
		draw_line(Vector2(0, r * s), Vector2(w, r * s), color)

func _on_input_controller_toggled_grid() -> void:
	self.visible = not self.visible;
