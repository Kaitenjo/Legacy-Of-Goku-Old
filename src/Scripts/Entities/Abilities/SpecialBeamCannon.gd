extends Node2D
class_name SpecialBeamCannon

var direction: int

var last_position: Vector2
var run_out_of_energy: bool = false

var vector: Vector2
var length: float = 1
var increase_length: int = 8
var INCREASE: int = 320
var completed: bool = false
var colliding: bool = false

var cooldown_explosion: bool = true
var random: RandomNumberGenerator = RandomNumberGenerator.new()

var sprite_body: Texture = load(Paths.MAKANKOSAPPO_TEXTURE)
var last_sprite: Sprite

func init(caster: KinematicBody2D, attack_direction: int, character_direction: int, layer: int, power: int) -> Vector2:
	Events.connect("stop_continuous_attack", self, "run_out_of_energy") 
	var positions: Dictionary = {
		Direction.Directions.LEFT: Vector2(-21, 3),  
		Direction.Directions.RIGHT: Vector2(21, 3),
		Direction.Directions.UP: Vector2(2, -3), 
		Direction.Directions.DOWN: Vector2(0.5, 27.5),
		Direction.Directions.CN1: {
			Direction.Axis.HORIZONTAL: Vector2(-20, -8),
			Direction.Axis.VERTICAL: Vector2(-11, -18)
		},
		Direction.Directions.CN2: {
			Direction.Axis.HORIZONTAL: Vector2(20, -8),
			Direction.Axis.VERTICAL: Vector2(13, -18)
		},
		Direction.Directions.CN3: {
			Direction.Axis.HORIZONTAL: Vector2(-17, 15),
			Direction.Axis.VERTICAL: Vector2(-15, 18)
		},
		Direction.Directions.CN4: {
			Direction.Axis.HORIZONTAL: Vector2(17, 15),
			Direction.Axis.VERTICAL: Vector2(14, 18)
		}
	}
	if attack_direction in [0, 4, 6]:
		$Body/Head.flip_v = true
		$Body/Head.position.y = -$Body/Head.position.y
		$Body/Bodies/Body.flip_v = true
		$Tail.flip_v = true
	
	vector = Direction.get_vector(attack_direction) * INCREASE
	rotation_degrees = Direction.get_degrees(attack_direction)
	$Body/Area.init(caster, layer, attack_direction, power, 48, 0, 0.15, AttackArea.Type.RayAbility)
	last_sprite = $Body/Bodies/Body
	play_sound()
	return Direction.get_ability_position(positions, character_direction, attack_direction)

func play_sound() -> void:
	yield(Utility.pause(0), "completed")
	AudioManager.play_combact_sound("SpecialBeamCannon1")
	yield(Utility.pause(0.39), "completed")
	AudioManager.play_combact_sound("SpecialBeamCannon2")
	
func _physics_process(delta: float) -> void:
	if not completed:
		if Input.is_action_pressed("kamehameha") and not run_out_of_energy:
			last_position = $Body.position
				
			if not colliding:
				if length < 16:
					length += increase_length
					last_sprite.region_rect = Rect2(0, 0, length, 8)
					$Body/Area.scale.x += 0.25
					$Body/Area.position.x += 4.25
				else:
					var sprite: Sprite = Sprite.new()
					sprite.texture = sprite_body
					sprite.centered = false
					sprite.region_enabled = true
					sprite.region_rect = Rect2(0, 0, 0, 8)
					length = 0
					sprite.position = Vector2(last_sprite.position.x + 16, -4)
					sprite.flip_v = last_sprite.flip_v
					last_sprite = sprite
					$Body/Bodies.add_child(last_sprite)
				
			if not colliding and $Body.move_and_collide(vector * delta):
				colliding = true
				vector = Vector2()
				$Body/HitBox.disabled = true
				$Body.position = last_position
		else:
			stop()
			Events.emit_signal("enable_player")
	else:
		if length > 0:
			length -= increase_length
			last_sprite.region_rect = Rect2(0, 0, length, 8)
			$Body/Area.scale.x -= 0.25
			$Body/Area.position.x -= 4.25
		elif $Body/Bodies.get_child_count() - 1:
			$Body/Bodies.remove_child(last_sprite)
			last_sprite = $Body/Bodies.get_child($Body/Bodies.get_child_count() - 1)
			length = 16
		else:
			AudioManager.stop_combact_sound("SpecialBeamCannon2")
			$Body/Head.visible = false
			queue_free()
	
	if colliding:
		colliding_cannon()
			
func colliding_cannon() -> void:
	if cooldown_explosion:
		cooldown_explosion = false
		$Explosion.start()
		random.randomize()
		Events.emit_signal("show_explosion", $Body/Head.global_position + Vector2(random.randf_range(-15, 15), random.randf_range(-15, 15)))

func stop():
	completed = true
	Events.emit_signal("stop_use_energy")
	if self.has_node("Tail"): $Tail.queue_free()
	length = 1

func _on_Explosion_timeout() -> void:
	cooldown_explosion = true

func run_out_of_energy() -> void:
	run_out_of_energy = true
