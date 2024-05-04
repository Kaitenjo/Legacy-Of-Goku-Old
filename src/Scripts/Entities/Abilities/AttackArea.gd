extends Area2D
class_name AttackArea

enum Type {
	BaseAttack
	Ability
	RayAbility
}

var caster: KinematicBody2D
var direction: int
var damage: int
var knockback: float
var time_knockback: float
var tick_damage: float
var type: int

signal update_knockback(knockback)

func init(caster: KinematicBody2D, layer: int, direction: int, damage: int, knockback: float, time_knockback: float = 0, tick_damage: float = 0, type: int = 0) -> void:
	self.caster = caster
	self.direction = direction
	self.damage = damage
	self.knockback = knockback
	self.time_knockback = time_knockback
	self.tick_damage = tick_damage
	self.type = type
	self.set_collision_mask_bit(layer, true)
 
func enable():
	get_child(0).call_deferred("set", "disabled", false)

func disable():
	get_child(0).call_deferred("set", "disabled", true)

func set_rotate(direction: int) -> void:
	rotation_degrees = Direction.get_degrees(direction)
	
func clone() -> AreaData:
	return AreaData.new(caster, direction, damage, knockback, time_knockback, tick_damage, type)

func update_knockback(value: float):
	emit_signal("update_knockback", value)

class AreaData:
	var caster: KinematicBody2D
	var direction: int
	var damage: int
	var knockback: float
	var time_knockback: float
	var tick_damage: float
	var type: int
	
	func _init(caster: KinematicBody2D, direction: int, damage: int, knockback: float, time_knockback: float = 0, tick_damage: float = 0, type: int = 0):
		self.caster = caster
		self.direction = direction
		self.damage = damage
		self.knockback = knockback
		self.time_knockback = time_knockback
		self.tick_damage = tick_damage
		self.type = type
