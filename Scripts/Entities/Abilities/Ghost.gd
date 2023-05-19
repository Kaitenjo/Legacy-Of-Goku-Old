extends Node
class_name GhostAttack

func _ready():
	yield(Utility.animate(self, "modulate", Color(1, 1, 1, 1), Color(1, 1, 1 , 0), 0.75), "completed")
	queue_free()
	
func init(sprite_name: String, sprite_animation: String, sprite_frame: int, flip_h: bool, position: Vector2) -> GhostAttack:
	var sprite: AnimatedSprite = Utility.load_sprite(sprite_name)
	sprite.animation = sprite_animation
	sprite.frame = sprite_frame
	sprite.flip_h = flip_h
	sprite.position = position
	add_child(sprite)
	return self
	
	
