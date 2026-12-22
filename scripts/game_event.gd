class_name GameEvent


enum Type {
	NONE,
	TOGGLED_GRID,
	PRIMARY_CLICKED,
	SECONDARY_CLICKED,
	PRIMARY_DRAG_COMPLETED,
	PRIMARY_DRAGGING,
	SECONDARY_DRAG_COMPLETED,
}

var type: Type

# move_entity_cell
var entity_id
var coords1: Vector2i
var coords2: Vector2i
var position2: Vector2

func _init(p_type: Type) -> void:
	self.type = p_type

static func create_none() -> GameEvent:
	return GameEvent.new(Type.NONE)

static func create_toggled_grid() -> GameEvent:
	return GameEvent.new(Type.TOGGLED_GRID)

static func create_primary_clicked(coords: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.PRIMARY_CLICKED)
	e.coords1 = coords
	return e

static func create_secondary_clicked(coords: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.SECONDARY_CLICKED)
	e.coords1 = coords
	return e

static func create_primary_drag_completed(coords1: Vector2i, coords2: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.PRIMARY_DRAG_COMPLETED)
	e.coords1 = coords1
	e.coords2 = coords2
	return e

static func create_primary_dragging(coords1: Vector2i, position2: Vector2) -> GameEvent:
	var e := GameEvent.new(Type.PRIMARY_DRAGGING)
	e.coords1 = coords1
	e.position2 = position2
	return e

static func create_secondary_drag_complete(coords1: Vector2i, coords2: Vector2i) -> GameEvent:
	var e := GameEvent.new(Type.SECONDARY_DRAG_COMPLETED)
	e.coords1 = coords1
	e.coords2 = coords2
	return e
