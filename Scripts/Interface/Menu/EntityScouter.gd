extends Area2D
class_name EntityScouter

var entity: BaseEntity.ScouterData
var sprite: AnimatedSprite

func init(entity: BaseEntity.ScouterData, node_scale: Vector2) -> Node2D:
	self.entity = entity
	position = entity.position / Settings.resolution
	var type = entity.type if entity.type != 'Npc' else 'Ally'
	$CommandLabel/Node.init(type)
	set_sprite(node_scale)
	return self

func set_sprite(node_scale: Vector2) -> void:
	sprite = Utility.load_sprite(entity.name)
	sprite.scale = node_scale
	sprite.play(entity.animation)
	sprite.playing = false
	sprite.frame = entity.frame
	sprite.flip_h = entity.flip_h
	sprite.z_index = 1
	unselect()
	add_child(sprite)
	
func select() -> void:
	sprite.material = load(Paths.SHADER + entity.type + ".tres")
	$CommandLabel/Node.show()

func unselect() -> void:
	sprite.material = load(Paths.SHADER + ".tres")
	$CommandLabel/Node.hide()
	
