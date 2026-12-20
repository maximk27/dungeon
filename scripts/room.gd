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
		var sprite = e.sprite
		sprite.texture = entity_types[e.type].texture
		entity_node.add_child(sprite)

	render_moved_entities(map_node);

# on each movement
func render_moved_entities(map: TileMapLayer) -> void:
	for e in entities:
		e.sprite.global_position = map.to_global(map.map_to_local(e.cell))
	

# ========================================================================
# HELPERS
# ========================================================================
func _to_flat(p: Vector2i) -> int:
	# c, r
	return p.x + p.y * self.m

func _to_grid(idx: int) -> Vector2i:
	# c, r
	return Vector2i(idx % self.m, int(idx / self.m))

func _init_generate(p_n: int, p_m: int, num_entities: int, start_pos: Vector2i) -> void:
	self.n = p_n
	self.m = p_m

	self.cells.resize(p_m * p_n)
	for i in cells.size():
		self.cells[i] = Cell.new(CellType.Type.FLOOR)
	self.cells[_to_flat(Vector2i(2, 2))].type = CellType.Type.WALL

	self.entities.resize(num_entities)
	self.entities[Config.P0_ENTITY_ID] = Entity.new(Config.P0_ENTITY_ID, start_pos, EntityType.Type.PLAYER)
	self.entities[1] = Entity.new(1, Vector2i(3, 3), EntityType.Type.RED_ENEMY)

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
