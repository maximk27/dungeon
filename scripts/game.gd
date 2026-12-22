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
	var ge: GameEvent = self.input_controller.parse_event(event, map_node)
	match ge.type:
			GameEvent.Type.TOGGLED_GRID:
				print("grid toggled")
				grid_overlay_node.toggle_visible()
			GameEvent.Type.CELL_CLICKED:
				print("cell click at ", ge.coords1)
			GameEvent.Type.CELL_DRAG_COMPLETED:
				print("drag completed from ", ge.coords1, " to ", ge.coords2)
			GameEvent.Type.CELL_DRAGGING:
				print("dragging from ", ge.coords1, " to ", ge.coords2)
			_:
				pass

	
	
	
