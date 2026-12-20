class_name EntityType
extends TypedResource

enum Type { PLAYER, RED_ENEMY };

@export var type: Type;
@export var texture: Texture2D;

func get_type() -> int:
	return self.type;
