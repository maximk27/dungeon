class_name ClickDragEvent

enum Type {
	NONE,
	DRAG_COMPLETED,
	DRAGGING,
	CLICKED,
}

var action: StringName
var type: Type
var position1: Vector2
var position2: Vector2

func _init(p_type: Type):
	self.type = p_type

static func create_none() -> ClickDragEvent:
	return ClickDragEvent.new(Type.NONE)

static func create_drag_completed(p_position1: Vector2, p_position2: Vector2, p_action: StringName) -> ClickDragEvent:
	var me := ClickDragEvent.new(Type.DRAG_COMPLETED)
	me.action = p_action
	me.position1 = p_position1
	me.position2 = p_position2
	return me

static func create_dragging(p_position1: Vector2, p_position2: Vector2, p_action: StringName) -> ClickDragEvent:
	var me := ClickDragEvent.new(Type.DRAGGING)
	me.action = p_action
	me.position1 = p_position1
	me.position2 = p_position2
	return me


static func create_clicked(p_position: Vector2, p_action: StringName) -> ClickDragEvent:
	var me := ClickDragEvent.new(Type.CLICKED)
	me.action = p_action
	me.position1 = p_position
	return me
