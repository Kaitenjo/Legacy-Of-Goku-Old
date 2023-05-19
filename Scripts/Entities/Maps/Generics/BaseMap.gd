extends Node2D

class_name BaseMap

var limit_left: int = 0
var limit_right: int  = 0
var limit_top: int  = 0
var limit_bottom: int  = 0
var map_name: String = ""
var music_path: String = ""
var zone: String = ""
var events: Array = []

signal end_action(val)

func is_cutscene_event(event_occurring, actual_event):
	return event_occurring and events[actual_event] is CutsceneEvent

func is_entity_event(event_occurring, actual_event):
	return event_occurring and events[actual_event] is BaseEvent
	
func get_event(actual_event):
	return events[actual_event]
	
func load_map(event_occurring, actual_event):
	var standard_entities = true
	
	if is_entity_event(event_occurring, actual_event): 
		yield(events[actual_event].exec(), "completed")
		standard_entities = not events[actual_event] is BossfightEvent
		
	AudioManager.play_music(music_path)
	Events.emit_signal("show_zone")
	
	if standard_entities: 
		load_standard_entities()
		
	Events.emit_signal("load_state_item")
	Events.emit_signal("load_state_npc_mission")
		
#ABSTRACT	
func load_standard_entities() -> void:
	pass

func load_enemies(enemies: Array) ->  void:
	var enemy_scene = load(Paths.ENEMY)
	var actual_enemy: BaseEnemy
	for enemy in enemies:
		actual_enemy = enemy_scene.instance()
		actual_enemy.script = load(Paths.ENEMIES_SCRIPTS + enemy.name + ".gd")
		$YSort.add_child(actual_enemy.init(enemy.name, enemy.position, enemy.increase, $Navigation, enemy.path, enemy.direction, enemy.left_animation, enemy.is_boss))
	
func open_dialogue(new_data, wait_time):
	Events.emit_signal("open_interface", "Dialogue", new_data)
	yield(self, "end_action")
	yield(Utility.pause(wait_time), "completed")
	
func close_dialogue_box():
	emit_signal("end_action")

func set_state_items(data):
	if not data.empty():
		for child in $YSort.get_children():
			if child.is_in_group("Item"): child.set_state_item(data[child.id])

func set_state_mission_npcs(data):
	for value in data.keys():
		$YSort.get_node(value).load_state_mission(data[value])
	
	
