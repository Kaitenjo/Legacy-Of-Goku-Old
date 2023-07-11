extends Node2D
class_name StateTimer

signal state_timer_completed(val)
var timer: Timer = Timer.new()

func _ready():
	timer = Timer.new()
	add_child(timer)
	timer.one_shot = true
	timer.connect("timeout", self, "wait_completed")
	
func wait(time: float) -> void:
	yield(Utility.pause(0), "completed")
	timer.wait_time = time
	timer.start()

func wait_completed() -> void:
	emit_signal("state_timer_completed", true)
	
func state_changed():
	timer.stop()
	emit_signal("state_timer_completed", false)

func pause():
	timer.paused = true
	
func resume():
	timer.paused = false
