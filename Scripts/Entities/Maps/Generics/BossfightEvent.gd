extends BaseEvent

class_name BossfightEvent

var boss_data: EnemyData
var post_boss_function: Object

signal post_boss_exec

func _init(function: Object, boss_name: String, position: Vector2, direction: int, velocity: int, post_function: Object, left_animation = false).(function) -> void:
	boss_data = EnemyData.new(boss_name, position, velocity, [], direction, left_animation, true)
	post_boss_function = post_function

func exec() -> void:
	Events.connect("boss_defeated", self, "exec_post_boss")
	yield(function.call_func(boss_data), "completed")
	Events.emit_signal("initialize_boss_bar", Info.get_enemy_stats().get(boss_data.name).get("Max Health"), boss_data.name)

func exec_post_boss() -> void:
	yield(post_boss_function.call_func(), "completed")

