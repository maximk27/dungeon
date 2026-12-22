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
				grid_overlay_node.toggle_visible()
			GameEvent.Type.PRIMARY_CLICKED:
				print("primary click")
				# restore sprite position
				self.room.sync_entity_sprite_to_cell(Config.P0_ENTITY_ID, map_node)
			GameEvent.Type.SECONDARY_CLICKED:
				print("secondary click")
			GameEvent.Type.PRIMARY_DRAG_COMPLETED:
				var res := self.room.maybe_player_move(ge)
				if not res.ok:
					print("move rejected: ", res.reason)
				self.room.sync_entity_sprite_to_cell(Config.P0_ENTITY_ID, map_node)
			GameEvent.Type.PRIMARY_DRAGGING:
				self.room.maybe_show_player_drag(ge, map_node)
			GameEvent.Type.SECONDARY_DRAG_COMPLETED:
				print("secondary drag complete")

	
	
	
