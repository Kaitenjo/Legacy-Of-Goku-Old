extends Area2D
class_name EntityScouter

var entity: EntityScouter.MappedEntity
var sprite: AnimatedSprite

func init(entity: EntityScouter.MappedEntity, node_scale: Vector2) -> Node2D:
	self.entity = entity
	position = entity.position / Settings.resolution
	set_sprite(node_scale)
	return self

func set_sprite(node_scale: Vector2) -> void:
	sprite = Utility.load_sprite(entity.name)
	sprite.scale = node_scale
	sprite.play(entity.animation)
	sprite.flip_h = entity.flip_h
	sprite.z_index = 3
	unselect()
	add_child(sprite)
	
func select() -> void:
	sprite.material = load(Paths.SHADER + entity.type + ".tres")

func unselect() -> void:
	sprite.material = load(Paths.SHADER + ".tres")
	
class MappedEntity:
	var name: String
	var position: Vector2
	var type: String
	var stats: Dictionary
	var animation: String
	var flip_h: bool
	
	func _init(name: String, position: Vector2, type: String, stats: Dictionary, animation: String, flip_h: bool):
		self.name = name
		self.position = position
		self.type = type
		self.stats = stats
		self.animation = animation
		self.flip_h = flip_h
