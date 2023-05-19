extends Area2D

class_name AttackArea

var caster: KinematicBody2D
var direction: int
var damage: int
var knockback: float
var time_knockback
var tick_damage
var type: String = ""

signal update_knockback(knockback)

func init(caster: KinematicBody2D, layer: int, direction: int, damage: int, knockback: float, time_knockback, tick_damage, type: String = "") -> void:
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
	
func clone() -> Dictionary:
	return { 
		"Caster": caster, 
		"Direction" : direction,
		"Damage": damage,
		"Knockback": knockback,
		"Time Knockback": time_knockback,
		"Tick Damage": tick_damage,
		"Type": type
		}

func update_knockback(value: float):
	emit_signal("update_knockback", value)
