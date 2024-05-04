extends CanvasLayer

func fade() -> void:
	$ColorRect/AnimationPlayer.play("fade")
	yield($ColorRect/AnimationPlayer, "animation_finished")
	Events.emit_signal("fade_completed")

func show() -> void:
	$ColorRect/AnimationPlayer.play("show")
	yield($ColorRect/AnimationPlayer, "animation_finished")
	Events.emit_signal("show_completed")
