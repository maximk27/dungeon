class_name Entity;

var cell: Vector2i;
var id: int;
var type: EntityType.Type;

func _init(id: int, cell: Vector2i, type: EntityType.Type) -> void:
	self.id = id;
	self.cell = cell;
	self.type = type;
