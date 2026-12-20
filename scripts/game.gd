extends Node

var room: Room

@onready var map_node: TileMapLayer = $Map
@onready var entity_node: Node2D = $Entities
@onready var camera_node: Camera2D = $Camera
@onready var grid_overlay_node: Node2D = $GridOverlay

var input_controller := InputController.new()

func _ready() -> void:
	# room
	self.room = Room.init_generate(Config.N, Config.M, 2, Vector2i(1, 1))
	self.room.build_view(map_node, entity_node)
	self.camera_node.position = Vector2(Config.M, Config.N) * Config.TILE_SIZE / 2;
	


func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	var game_event: GameEvent = self.input_controller.parse_event(event, map_node)
	match game_event.type:
			GameEvent.Type.TOGGLE_GRID:
				grid_overlay_node.toggle_visible()
			_:
				print("none")

	
	
	
