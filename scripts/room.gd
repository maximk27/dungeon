class_name Room;

enum CellType { 
	FLOOR,
	WALL
};

var n: int; # rows
var m: int; # cols
var cell_types: Array[CellType];
var occupants: Dictionary[Vector2i, int];
var entities: Array[Entity]

static func init_generate(n: int, m: int) -> Room:
	var r := Room.new();
	return r;

func render() -> void:
	for entity in entities:
		pass

	pass






