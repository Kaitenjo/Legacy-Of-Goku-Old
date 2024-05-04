extends Control

func init(boss_life: int, boss_name: String) -> void:
	$Life.max_value = boss_life
	$Life.value = boss_life
	$BossPortrait.texture = Utility.load_icon_boss(boss_name)
	$NameBoss.init(boss_name.to_upper())
	move_on_screen()
	
func update_health(new_hp: int) -> void:
	Utility.animate($Life, "value", $Life.value, new_hp, 0.05)

func move_on_screen() -> void:
	Utility.animate(self, "rect_position", rect_position, Vector2(rect_position.x, -125 + 205 *  Settings.resolution.y), 0.75)
	
func move_off_screen() -> void:
	Utility.animate(self, "rect_position", rect_position, Vector2(rect_position.x, -125), 0.75)
