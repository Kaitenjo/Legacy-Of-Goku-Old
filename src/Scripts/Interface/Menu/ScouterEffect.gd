extends AnimatedSprite

var enable: bool = false

func _ready() ->void:
	change_frame()
	
func change_frame() -> void:
	if enable:
		frame = Utility.random_int(0, 10)
		yield(Utility.pause(0.03 + rand_range(0.015, 0.03)), "completed")
		change_frame()

func enable() -> void:
	enable = true
	change_frame()

func disable() -> void:
	enable = false
