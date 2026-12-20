extends Node

var room: Room

@onready var map_node: TileMapLayer = $Map
@onready var entity_node: Node2D = $Entities

func _ready() -> void:
	self.room = Room.init_generate(Config.N, Config.M, 2, Vector2i(1, 1))
	self.room.build_view(map_node, entity_node)


func _process(delta: float) -> void:
	pass
