extends BaseEnemy
class_name Eagle

var has_hit: bool = false

func _ready() -> void:
	set_collision_layer_bit(0, false)

func enable_vertical_collision() -> void:
	pass
	
func enable_horizontal_collision() -> void:
	pass

func on_BaseAttack_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player:
		$Sprite.frame = 1
		has_hit = true
