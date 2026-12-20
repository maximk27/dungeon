extends Node

var room: Room;

@onready var map: TileMapLayer = $Map;

func _ready() -> void:
	self.room = Room.init_generate(Config.N, Config.M, 4, Vector2i(1, 1));
	self.room.render(map);


func _process(delta: float) -> void:
	pass
