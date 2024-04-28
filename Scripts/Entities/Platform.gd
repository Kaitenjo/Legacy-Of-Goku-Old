extends Node2D
class_name Platform

export var id: int

var map: String
var platform_target: int
var movements: Array
var position_spawn: Vector2
var direction: int

func init(map: String, platform_target: int, movements: Array, position_spawn: Vector2, direction: int = Direction.Directions.LEFT) -> void:
	self.map = map
	self.platform_target = platform_target
	self.movements = movements
	self.position_spawn = position_spawn
	self.direction = direction
	$Sprite.rotation_degrees = Direction.get_degrees(direction)
	
func _ready() -> void:
	set_process_input(false)
	$CommandLabel/Control.init("Ally")
	
func enable_input() -> void:
	set_process_input(true)
	$CommandLabel/Control.show()
	
func disable_input() -> void:
	set_process_input(false)
	$CommandLabel/Control.hide()
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		AudioManager.play_environment_sound("Fly")
		disable_input()
		Events.emit_signal("platform_change_map", map, platform_target, movements, position_spawn)

func get_opposite_movements() -> Array:
	var new_movements = []
	movements.invert()
	for movement in movements:
		new_movements.append(FlyMovement.new(Direction.get_opposite_direction(movement.direction), movement.time))
	movements.invert()
	return new_movements

	
func _on_Area_body_entered(_body: KinematicBody2D) -> void:
	Events.emit_signal("player_enter", self)

func _on_Area_body_exited(_body: KinematicBody2D) -> void:
	Events.emit_signal("player_leave", self)

class FlyMovement:
	var direction: int
	var time: float
	
	func _init(direction: int, time: float):
		self.direction = direction
		self.time = time
