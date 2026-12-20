class_name GameEvent


enum Type {
	NONE,
	TOGGLE_GRID,
	MOVE_ENTITY_CELL,
}

var type: Type

# move_entity_cell
var entity_id
var next_cell: Vector2i

static func create_none() -> GameEvent:
	var e := GameEvent.new()
	e.type = Type.NONE
	return e

static func create_toggle_grid() -> GameEvent:
	var e := GameEvent.new()
	e.type = Type.TOGGLE_GRID
	return e

static func create_move_entity_cell(p_entity_id: int, p_next_cell: Vector2i) -> GameEvent:
	var e := GameEvent.new()
	e.type = Type.MOVE_ENTITY_CELL
	e.entity_id = p_entity_id
	e.next_cell = p_next_cell
	return e
