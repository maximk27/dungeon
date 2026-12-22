class_name CellType
extends TypedResource

enum Type { FLOOR0, FLOOR1, WALL }

@export var type: Type
@export var atlas_coords: Vector2i
@export var walkable: bool

func get_type() -> int:
	return self.type

