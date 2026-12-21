class_name Room

# consts
const SOURCE_ID = 0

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
			var atlas_coord = cell_types[int(cell_type)].atlas_coords
			map_node.set_cell(cell_coord, SOURCE_ID, atlas_coord)

	for e in entities:
		assert(e != null)
		entity_node.add_child(e.sprite)

	render_moved_entities(map_node);

# on each movement
func render_moved_entities(map_node: TileMapLayer) -> void:
	for e in entities:
		e.sprite.global_position = map_node.to_global(map_node.map_to_local(e.cell))

# returns success, else modifies nothing
func maybe_player_move(ge: GameEvent) -> Result:
	assert(ge.type == GameEvent.Type.CELL_DRAG_COMPLETED)
	if not _is_inside(ge.coords1) or not _is_inside(ge.coords2):
		return Result.fail("outside")

	var cell1 := self.cells[_to_flat(ge.coords1)]
	if not cell1.occupying_entity_id == Config.P0_ENTITY_ID:
		return Result.fail("not player")

	var cell2 := self.cells[_to_flat(ge.coords2)]
	if not self.cell_types[cell1.type].walkable or not self.cell_types[cell2.type].walkable:
		return Result.fail("not walkable")

	# mutate state
	
	return Result.success()


# ========================================================================
# HELPERS
# ========================================================================
func _is_inside(coord: Vector2i) -> bool:
	return coord > Vector2i.ZERO and coord < Vector2i(self.m, self.n)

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
		self.cells[i] = Cell.new(CellType.Type.FLOOR)
	self.cells[_to_flat(Vector2i(2, 2))].type = CellType.Type.WALL

	self.entities.resize(num_entities)
	assert(_maybe_create_entity(Config.P0_ENTITY_ID, start_pos, EntityType.Type.PLAYER))
	assert(_maybe_create_entity(1, Vector2i(3, 3), EntityType.Type.RED_ENEMY))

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
