class_name Cell

var occupying_entity_id: int = Config.NO_ENTITY_ID
var type: CellType.Type

func _init(p_type: CellType.Type) -> void:
	self.type = p_type
