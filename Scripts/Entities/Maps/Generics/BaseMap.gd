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
	for enemy in enemies:
		var actual_enemy: BaseEnemy = enemy_scene.instance()
		actual_enemy.script = load(Paths.ENEMIES_SCRIPTS + enemy.name + ".gd")
		actual_enemy = actual_enemy.init(enemy.name, enemy.position, enemy.increase, $Navigation, enemy.path, enemy.direction, enemy.left_animation, enemy.is_boss, enemy.random_walk)
		if enemy.random_walk: generate_entity_bounds(actual_enemy, 100)
		$YSort.add_child(actual_enemy)
		
func load_npcs(npcs: Array) ->  void:
	var npc_scene = load(Paths.NPC)
	for npc_data in npcs:
		var npc = npc_scene.instance().init(npc_data.name, npc_data.position, $Navigation, npc_data.dialogues, npc_data.path, npc_data.type, npc_data.random_walk, npc_data.mission, npc_data.exists_left_animation, npc_data.animate_scouter)
		if npc_data.random_walk: generate_entity_bounds(npc, 20)
		$YSort.add_child(npc)

func generate_entity_bounds(entity: KinematicBody2D, size_area: int):
	var area: Area2D = Area2D.new()
	var collision: CollisionShape2D = CollisionShape2D.new()
	collision.shape = RectangleShape2D.new()
	collision.shape.extents = Vector2(size_area, size_area)
	area.position = entity.position + entity.get_node("InteractionArea").position if entity is BaseNpc else entity.position
	area.set_collision_mask_bit(0, false)
	area.set_collision_layer_bit(0, false)
	area.set_collision_mask_bit(9, true)
	area.add_child(collision)
	area.connect("body_exited", entity, "bounds_exited") 
	$YSort.add_child(area)
		
func open_dialogue(new_data, wait_time):
	Events.emit_signal("open_interface", "Dialogue", new_data)
	yield(self, "end_action")
	yield(Utility.pause(wait_time), "completed")
	
func close_dialogue_box():
	emit_signal("end_action")
	
	
