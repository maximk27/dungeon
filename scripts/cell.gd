class_name Cell

var occupying_entity_id: int
var type: CellType.Type

func _init(p_type: CellType.Type) -> void:
	self.type = p_type
	self.occupying_entity_id = -1
