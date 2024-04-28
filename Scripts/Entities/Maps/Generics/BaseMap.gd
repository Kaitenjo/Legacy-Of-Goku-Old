extends Node2D
class_name BaseMap

var camera_bounds: Player.CameraBounds = Player.CameraBounds.new()
var map_name: String = ""
var music_path: String = ""
var zone: String = ""
var events: Array = []
var entities_handler: EntitiesHandler
var payload: Dictionary = {}

signal end_action(val)

func _ready():
	entities_handler = $YSort

func is_cutscene_event(is_event_occurring: bool, actual_event: int):
	return is_event_occurring and events[actual_event] is CutsceneEvent

func is_entity_event(is_event_occurring: bool, actual_event: int):
	return is_event_occurring and events[actual_event] is BaseEvent
	
func get_event(actual_event: int):
	return events[actual_event]
	
func load_map(map_data: GameData.Map):
	var standard_entities = true
	
	if is_entity_event(map_data.is_event_occurring, map_data.actual_event): 
		yield(events[map_data.actual_event].exec(), "completed")
		standard_entities = not events[map_data.actual_event] is BossfightEvent
		
	AudioManager.play_music(music_path)
	Events.emit_signal("show_zone")
	
	if standard_entities: 
		load_default_entities()

	entities_handler.load_items(map_data.items)
	entities_handler.load_missions(map_data.npcs)
		
#ABSTRACT	
func load_default_entities() -> void:
	pass

func load_enemies(enemies: Array) ->  void:
	var enemy_scene = load(Paths.ENEMY)
	for enemy in enemies:
		var actual_enemy: BaseEnemy = enemy_scene.instance()
		actual_enemy.script = load(Paths.ENEMIES_SCRIPTS + enemy.name + ".gd")
		actual_enemy = actual_enemy.init(enemy.name, enemy.position, enemy.increase, $Navigation, enemy.path, enemy.direction, enemy.left_animation, enemy.is_boss, enemy.random_walk)
		if enemy.random_walk: generate_entity_bounds(actual_enemy, 100)
		entities_handler.add_enemy(actual_enemy)
		
func load_npcs(npcs: Array) ->  void:
	var npc_scene = load(Paths.NPC)
	for npc_data in npcs:
		var npc = npc_scene.instance().init(npc_data.name, npc_data.position, $Navigation, npc_data.dialogues, npc_data.path, npc_data.type, npc_data.random_walk, npc_data.mission, npc_data.exists_left_animation, npc_data.animate_scouter)
		if npc_data.random_walk: generate_entity_bounds(npc, 20)
		entities_handler.add_npc(npc)

func load_items(items: Array) -> void:
	var item_scene = load(Paths.ITEM)
	for item_data in items:
		entities_handler.add_item(item_scene.instance().init(item_data.id, item_data.category, item_data.item_name, item_data.position))

func change_map(map: String, position: Vector2, direction: int, new_direction = null, payload: Dictionary = {}) -> void:
	Events.emit_signal("change_map", map, position, direction, new_direction, payload)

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
	entities_handler.add_child(area)
		
func open_dialogue(new_data, wait_time):
	Events.emit_signal("open_interface", "Dialogue", new_data)
	yield(self, "end_action")
	yield(Utility.pause(wait_time), "completed")
	
func close_dialogue_box():
	emit_signal("end_action")

class FlyMovement:
	var direction: int
	var animation: String
	var time: float
	
	func _init(direction: int, animation: String, time: float):
		self.direction = direction
		self.animation = animation
		self.time = time
	
