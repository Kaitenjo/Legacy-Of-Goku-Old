extends Node2D
class_name FinalFlash

var collision_size: Vector2 = Vector2(0.5, 16)
var direction: int
var run_out_of_energy: bool = false
var max_length: Vector2
var completed: bool = false

func init(caster: KinematicBody2D, attack_direction: int, character_direction: int, layer: int, power: int) -> Vector2:
	Events.connect("stop_continuous_attack", self, "run_out_of_energy")
	var positions: Dictionary = {
		Direction.Directions.LEFT: Vector2(-27.5, 4.5),  
		Direction.Directions.RIGHT: Vector2(27.5, 4.5),
		Direction.Directions.UP: Vector2(0, -28.5), 
		Direction.Directions.DOWN:  Vector2(0, 23.5),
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
	rotation_degrees = Direction.get_degrees(attack_direction)
	$Area.init(caster, layer, attack_direction, power, 48, 0, 0.15, AttackArea.Type.RayAbility)
	return Direction.get_ability_position(positions, character_direction, attack_direction)
	
func _ready() -> void:
	$Body.region_rect = Rect2(0, 0, get_increase(), 13)
	$Area.scale.x = get_increase()
	$Area.position.x = -$Area.scale.x/2
	$Tail.play("default")
	play_sound()
	yield(set_next_frame(Paths.FINAL_FLASH_2, 25, -12.5), "completed")
	yield(set_next_frame(Paths.FINAL_FLASH_3, 32, -16), "completed")

func play_sound() -> void:
	yield(Utility.pause(0), "completed")
	AudioManager.play_combact_sound("FinalFlashFire")
	yield(Utility.pause(0.48), "completed")
	if not completed:
		AudioManager.play_combact_sound("FinalFlashLoop")
	
func _physics_process(delta: float) -> void:
	if not completed:
		if Input.is_action_just_released("kamehameha") or run_out_of_energy:
			stop()
			Events.emit_signal("enable_player")
	else:
		reduce(delta)

func set_max_length(max_length: Vector2) -> void:
	self.max_length = max_length
	
func reduce(delta: float) -> void:
	set_physics_process(false)
	AudioManager.stop_combact_sound("FinalFlashFire")
	AudioManager.stop_combact_sound("FinalFlashLoop")
	AudioManager.play_combact_sound("FinalFlashStop")
	$Tail.play("default", true)
	yield(set_frame(Paths.FINAL_FLASH_2, 25, -12.5), "completed")
	yield(set_next_frame(Paths.FINAL_FLASH_1, 13, -6.5), "completed")
	queue_free()

func set_next_frame(path: String, y: int, offset_y: int) -> void:
	yield(Utility.pause(0.05), "completed")
	$Body.texture = load(path)
	$Body.region_rect = Rect2(0, 0, get_increase(), y)
	$Body.offset = Vector2(-0.5, offset_y)

func set_frame(path: String, y: int, offset_y: int) -> void:
	yield(Utility.pause(0.05), "completed")
	$Body.texture = load(path)
	$Body.region_rect = Rect2(0, 0, get_increase(), y)
	$Body.offset = Vector2(-0.5, offset_y)
	
func get_increase() -> float:
	return (abs(max_length.x * sqrt(2)) if max_length.x and max_length.y else abs(max_length.x if max_length.x else max_length.y)) + 20
	
func stop():
	completed = true
	Events.emit_signal("stop_use_energy")

func run_out_of_energy() -> void:
	run_out_of_energy = true
