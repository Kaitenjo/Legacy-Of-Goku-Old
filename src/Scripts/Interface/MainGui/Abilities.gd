extends Control

func load_character(actual_character: String, sprite: String) -> void:
	var path: String = actual_character + "/" + sprite;
	$Ghost.texture = Utility.load_ghost_icon(path)
	$Punch.texture = Utility.load_punch_icon(path)
	$Special1.texture = Utility.load_ability_icon(actual_character, "Special1")
	$Defense.texture = Utility.load_defense_icon(path)
	$Fast.texture = Utility.load_fast_icon(path)

func move_off_screen() -> void:
	yield(Utility.animate(self, "rect_position", rect_position, Vector2(-130, 0), 0.75), "completed")

func move_on_screen() -> void:
	yield(Utility.animate(self, "rect_position", rect_position, Vector2(0, 0), 0.75), "completed")
