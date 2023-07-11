extends Area2D
class_name EntityScouter

var entity: BaseEntity.MappedEntity
var sprite: AnimatedSprite

func init(entity: BaseEntity.MappedEntity, node_scale: Vector2) -> Node2D:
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
	
