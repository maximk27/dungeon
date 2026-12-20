class_name Entity;

var id: int;
var cell: Vector2i;
var type: EntityType.Type;

func _init(p_id: int, p_cell: Vector2i, p_type: EntityType.Type) -> void:
	self.id = p_id;
	self.cell = p_cell;
	self.type = p_type;
