class_name GameEvent


enum Type {
	NONE,
	TOGGLE_GRID,
	CELL_CLICK,
	CELL_DRAG,
}

var type: Type

# move_entity_cell
var entity_id
var coords1: Vector2i
var coords2: Vector2i

func _init(p_type: Type) -> void:
	self.type = p_type

static func create_none() -> GameEvent:
	return GameEvent.new(Type.NONE)

static func create_toggle_grid() -> GameEvent:
	return GameEvent.new(Type.TOGGLE_GRID)

static func create_cell_click(coords: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.CELL_CLICK)
	e.coords1 = coords
	return e

static func create_cell_drag(coords1: Vector2i, coords2: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.CELL_DRAG)
	e.coords1 = coords1
	e.coords2 = coords2
	return e

