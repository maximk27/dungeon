class_name MouseEvent

enum Type {
	NONE,
	DRAG_COMPLETED,
	DRAGGING,
	CLICKED,
}

var type: Type
var position1: Vector2
var position2: Vector2

func _init(p_type: Type):
	self.type = p_type

static func create_none() -> MouseEvent:
	return MouseEvent.new(Type.NONE)

static func create_drag_completed(p_position1: Vector2, p_position2: Vector2) -> MouseEvent:
	var me := MouseEvent.new(Type.DRAG_COMPLETED)
	me.position1 = p_position1
	me.position2 = p_position2
	return me

static func create_dragging(p_position1: Vector2, p_position2: Vector2) -> MouseEvent:
	var me := MouseEvent.new(Type.DRAGGING)
	me.position1 = p_position1
	me.position2 = p_position2
	return me


static func create_clicked(p_position: Vector2) -> MouseEvent:
	var me := MouseEvent.new(Type.CLICKED)
	me.position1 = p_position
	return me
