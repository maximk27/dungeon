class_name Room

# consts
const PIECE_OFFSET := Vector2(0, -3)
const SOURCE_ID := 0

# set consts
var n: int # rows
var m: int # cols

# flyweight 
var cell_types: Array[CellType]
var entity_types: Array[EntityType]

# grid book keeping
var entities: Array[Entity]  # id -> 
var cells: Array[Cell]       # rm + c ->

static func init_generate(p_n: int, p_m: int, num_entities: int, start_pos: Vector2i) -> Room:
	var r := Room.new()
	r._init_type_arrays()
	r._init_generate(p_n, p_m, num_entities, start_pos)

	return r

# initializes
func build_view(map_node: TileMapLayer, entity_node: Node2D) -> void:
	for r in range(self.n):
		for c in range(self.m):
			var cell_coord = Vector2i(c, r)
			var idx := _to_flat(cell_coord)
			var cell_type := self.cells[idx].type

			if cell_type == CellType.Type.FLOOR0:
				# subtypes over floor0
				cell_type = (
					CellType.Type.FLOOR0 if (r + c) % 2 == 0
					else CellType.Type.FLOOR1
				)

			var atlas_coord = cell_types[int(cell_type)].atlas_coords
			map_node.set_cell(cell_coord, SOURCE_ID, atlas_coord)

	for e in entities:
		assert(e != null)
		entity_node.add_child(e.sprite)

	all_sync_entity_prite_to_cell(map_node)

func sync_entity_sprite_to_cell(entity_id: int, map_node: TileMapLayer) -> void:
	var e := self.entities[entity_id]
	e.sprite.global_position = (
		map_node.to_global(map_node.map_to_local(e.cell))  +
		PIECE_OFFSET
	)

func all_sync_entity_prite_to_cell(map_node: TileMapLayer) -> void:
	for e in entities:
		sync_entity_sprite_to_cell(e.id, map_node)

# sprite follows mouse cursor
# fails if not player
func maybe_show_player_drag(ge: GameEvent, map_node: TileMapLayer) -> Result:
	assert(ge.type == GameEvent.Type.PRIMARY_DRAGGING)
	if not _is_player_at(ge.coords1):
		return Result.fail("not player")

	self.entities[Config.P0_ENTITY_ID].sprite.global_position = map_node.to_global(ge.position2)
	return Result.success()

# returns success, else modifies nothing
func maybe_player_move(ge: GameEvent) -> Result:
	assert(ge.type == GameEvent.Type.PRIMARY_DRAG_COMPLETED)
	if not _is_inside(ge.coords1) or not _is_inside(ge.coords2):
		return Result.fail("outside")

	var cell1 := self.cells[_to_flat(ge.coords1)]
	if not _is_player_at(ge.coords1):
		return Result.fail("not player")

	var cell2 := self.cells[_to_flat(ge.coords2)]
	if not self.cell_types[cell1.type].walkable or not self.cell_types[cell2.type].walkable:
		return Result.fail("not walkable")
	if cell2.occupying_entity_id != Config.NO_ENTITY_ID:
		return Result.fail("occupied by entity %d" % cell2.occupying_entity_id)

	# mutate state
	cell1.occupying_entity_id = Config.NO_ENTITY_ID
	cell2.occupying_entity_id = Config.P0_ENTITY_ID
	self.entities[Config.P0_ENTITY_ID].cell = ge.coords2

	return Result.success()


# ========================================================================
# HELPERS
# ========================================================================
func _is_inside(coord: Vector2i) -> bool:
	return Rect2i(0, 0, self.m, self.n).has_point(coord)

func _is_player_at(coord: Vector2i) -> bool:
	return _is_inside(coord) and self.cells[_to_flat(coord)].occupying_entity_id == Config.P0_ENTITY_ID

func _to_flat(p: Vector2i) -> int:
	# c, r
	return p.x + p.y * self.m

func _to_grid(idx: int) -> Vector2i:
	# c, r
	return Vector2i(idx % self.m, int(idx / self.m))

# requires types to be init already
# returns whether success
func _maybe_create_entity(entity_id: int, coords: Vector2i, entity_type: EntityType.Type) -> bool:
	var cell: Cell = self.cells[_to_flat(coords)]
	if cell.occupying_entity_id != Config.NO_ENTITY_ID:
		return false

	cell.occupying_entity_id = entity_id
	self.entities[entity_id] = Entity.new(entity_id, coords, entity_type, entity_types[entity_type].texture)

	return true

func _init_generate(p_n: int, p_m: int, num_entities: int, start_pos: Vector2i) -> void:
	self.n = p_n
	self.m = p_m

	self.cells.resize(p_m * p_n)
	for i in cells.size():
		self.cells[i] = Cell.new(CellType.Type.FLOOR0)
	self.cells[_to_flat(Vector2i(2, 2))].type = CellType.Type.WALL

	self.entities.resize(num_entities)

	var res := (
		_maybe_create_entity(Config.P0_ENTITY_ID, start_pos, EntityType.Type.KING) and
		_maybe_create_entity(1, Vector2i(3, 3), EntityType.Type.KNIGHT)
	)
	assert(res)

func _init_type_arrays() -> void:
	self.cell_types.assign(
		_load_type_array(Config.CELL_RESOURCES_PATH, CellType.Type.size())
	)
	self.entity_types.assign(
		_load_type_array(Config.ENTITY_RESOURCES_PATH, EntityType.Type.size())
	)

func _load_type_array(dir: String, count: int) -> Array[TypedResource]:
	var mp: Array[TypedResource]
	mp.resize(count)
	for f in DirAccess.get_files_at(dir):
		var t: TypedResource = load(dir + f)
		var idx: int = t.get_type()
		# firt time
		assert(mp[idx] == null)
		mp[idx] = t
	
	# at least once
	for v in mp:
		assert(v != null)

	return mp
