class_name GameEvent


enum Type {
	NONE,
	TOGGLED_GRID,
	CELL_CLICKED,
	CELL_DRAG_COMPLETED,
	CELL_DRAGGING,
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

static func create_toggled_grid() -> GameEvent:
	return GameEvent.new(Type.TOGGLED_GRID)

static func create_cell_clicked(coords: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.CELL_CLICKED)
	e.coords1 = coords
	return e

static func create_cell_drag_completed(coords1: Vector2i, coords2: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.CELL_DRAG_COMPLETED)
	e.coords1 = coords1
	e.coords2 = coords2
	return e

static func create_cell_dragging(coords1: Vector2i, coords2: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.CELL_DRAGGING)
	e.coords1 = coords1
	e.coords2 = coords2
	return e
