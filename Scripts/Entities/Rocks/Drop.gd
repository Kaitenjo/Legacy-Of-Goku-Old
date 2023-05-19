extends Node2D
class_name DropRock

var percentage = 0
var health = true
var sound_path

func _on_Area2D_body_entered(_body: KinematicBody2D) -> void:
	var name_signal = "grab_health_drop" if health else "grab_energy_drop"
	Events.emit_signal(name_signal, percentage)
	self.visible = false
	AudioManager.play_interface_sound(sound_path)
	queue_free()

func get_off_set():
	return $Sprite.position.y
