class_name EnemyData

var name: String
var position: Vector2
var increase: int
var path: Array
var direction: int
var left_animation: bool
var is_boss: bool

func _init(name: String, position: Vector2, increase: int, path: Array, direction: int = 0, left_animation: bool = false, is_boss = false) -> void:
	self.name = name
	self.position = position
	self.increase = increase
	self.path = path
	self.direction = direction
	self.left_animation = left_animation
	self.is_boss = is_boss
