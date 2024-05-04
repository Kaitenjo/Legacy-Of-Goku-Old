extends Node2D
class_name CharacterCutscene

var tween: Tween

func init(name: String, position: Vector2, new_name: String) -> Node2D:
	var sprite: AnimatedSprite = Utility.load_sprite(name)
	sprite.set_name("Sprite")
	self.position = position
	add_child(sprite)
	set_name(new_name)
	return self
	
func move(movements: Array, final_animation: String, flip_h = false, backward = false):
	for movement in movements:
		play_animation(movement.initial_animation, movement.flip_h, movement.backward)
		tween = Tween.new()
		yield(Utility.animate(self, "position", self.position, movement.target, movement.time, tween), "completed")
	play_animation(final_animation, flip_h, backward)
	
func stop() -> void:
	tween.stop_all()
		
func play_animation(animation: String, flip_h: bool = false, backward: bool = false) -> void:
	$Sprite.flip_h = flip_h
	$Sprite.play(animation, backward)
	
func set_z_index(val: int) -> void:
	z_index = val

class CutsceneCharacterMovement:
	var target: Vector2
	var time: float
	var initial_animation: String
	var flip_h: bool
	var backward: bool
	
	func _init(target: Vector2, time: float, initial_animation: String, flip_h: bool = false, backward: bool = false):
		self.target = target
		self.time = time
		self.initial_animation = initial_animation
		self.flip_h = flip_h 
		self.backward = backward
		
