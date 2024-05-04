extends BaseEvent
class_name BossfightEvent

var boss_data: EnemyData
var post_boss_function: Object

func _init(function: Object, boss_name: String, position: Vector2, direction: int, velocity: int, post_function: Object, left_animation = false).(function) -> void:
	boss_data = EnemyData.new(boss_name, position, velocity, [], left_animation, true, direction)
	post_boss_function = post_function

func exec() -> void:
	Events.connect("boss_defeated", self, "exec_post_boss")
	yield(function.call_func(boss_data), "completed")
	Events.emit_signal("ask_boss_health")
	var boss_health = yield(Events, "response_boss_health")
	Events.emit_signal("initialize_boss_bar", boss_health, boss_data.name)

func exec_post_boss() -> void:
	yield(post_boss_function.call_func(), "completed")

