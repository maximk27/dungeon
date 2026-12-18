class_name CellType
extends TypedResource

enum Type { WALL, FLOOR };

@export var type: Type;
@export var sprite: Texture2D;
@export var walkable: bool;

func get_type() -> int:
	return self.type;

