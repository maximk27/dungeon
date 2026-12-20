class_name Entity

var id: int
var cell: Vector2i
var type: EntityType.Type
var sprite: Sprite2D

func _init(p_id: int, p_cell: Vector2i, p_type: EntityType.Type, p_texture: Texture2D) -> void:
	self.id = p_id
	self.cell = p_cell
	self.type = p_type
	self.sprite = Sprite2D.new()
	self.sprite.texture = p_texture
