extends YSort
class_name EntitiesHandler

var damage_label_scene: PackedScene = load(Paths.DAMAGE_LABEL)
var explosion_effect_scene: PackedScene = load(Paths.EXPLOSION)
var item_icon: Sprite = Sprite.new()
var interaction_entities: Array = []
var entities_in_scouter_range: Array = []

func _ready() -> void:
	Events.connect("add_entity_attack", self, "add_entity_attack")
	Events.connect("show_item", self, "show_item")
	Events.connect("open_npc_dialogue", self, "open_npc_dialogue")
	Events.connect("show_explosion", self, "show_explosion")
	Events.connect("add_drop", self, "add_drop")
	Events.connect("check_collision", self, "check_collision")
	Events.connect("death", self, "death")
	Events.connect("player_enter", self, "add_interaction_entity")
	Events.connect("player_leave", self, "remove_interaction_entity")
	Events.connect("enable_entities", self, "enable_entities")
	Events.connect("disable_entities", self, "disable_entities")
	Events.connect("closed_new_item_dialogue_box", self, "hide_item")
	Events.connect("entity_in_scouter_range", self, "entity_in_scouter_range")
	Events.connect("entity_out_scouter_range", self, "entity_out_scouter_range")
	Events.connect("get_entities_in_scouter_range", self, "get_entities_in_scouter_range")
	Events.connect("show_entities_sprite", self, "show_entities_sprite")
	Events.connect("check_collision_final_flash", self, "check_collision_final_flash")
	Events.connect("show_damage_label", self, "show_damage_label")
	Events.connect("load_character", self, "reset_index_dialogues_npc")
	Events.connect("disable_actual_entity", self, "disable_actual_entity")
	Events.connect("enable_actual_entity", self, "enable_actual_entity")
	
func open_npc_dialogue() -> void:
	disable_entities()
	$Player.play_animation(["Cutscene Stand"])
	
func end_npc_dialogue() -> void:
	enable_entities()

func update_npc(new_character_data: Dictionary) -> void:
	var new_sprite = new_character_data["Sprite"]
	for child in get_children():
		if child is BaseNpc and child.sprite.get_filename() == new_sprite:
			child.update(new_character_data)
				
func add_drop(path: String, position: Vector2) -> void:
	var drop = load(Paths.ROCK_DROPS + path + ".tscn").instance()
	drop.position = position - Vector2(0, -5 + drop.get_off_set())
	self.call_deferred("add_child", drop)
	
func show_item(item_icon_path: String) -> void:
	item_icon.texture = load(Paths.ITEMS_TEXTURES + item_icon_path + ".png")
	item_icon.z_index = 1
	item_icon.position = Vector2($Player.position.x, $Player.position.y - 24)
	add_child(item_icon)
	
func hide_item() -> void:
	remove_child(item_icon)
	$Player.play_animation(["Stand"])

func set_state_items(data):
	if not data.empty():
		for child in get_children():
			if child.is_in_group("Item"): child.set_state_item(data[child.id])

func set_state_mission_npcs(data):
	for value in data.keys():
		get_node(value).load_state_mission(data[value])
		
func add_entity_attack(entity_attack: Node2D) -> void:
	add_child(entity_attack)

func check_collision(vector_teleport: Vector2) -> void:
	var body: TeleportDummy = load(Paths.TELEPORT_COLLISION).instance().init($Player.position, vector_teleport * 150)
	add_child(body)
	body.enable()
	Events.emit_signal("checked_collision", yield(Events, "is_colliding"))
	remove_child(body)

func show_explosion(position: Vector2) -> void:
	yield(Utility.pause(0), "completed")
	var explosion_effect: AnimatedSprite = explosion_effect_scene.instance()
	explosion_effect.position = position
	add_child(explosion_effect)
	explosion_effect.play()
	yield(explosion_effect, "animation_finished")
	explosion_effect.queue_free()
		
func disable_entities() -> void:
	if interaction_entities.size(): interaction_entities[0].disable() if interaction_entities[0] is BaseNpc else interaction_entities[0].disable_input() 
	disable_player()
	for child in get_children(): if child is BaseEnemy or child is BaseNpc: child.disable()
			
func enable_entities() -> void:
	enable_player()
	if interaction_entities.size(): 
		if interaction_entities[0] is BaseNpc: interaction_entities[0].enable()
		interaction_entities[0].enable_input() 
	for child in get_children(): if child is BaseEnemy or child is BaseNpc: child.enable()

func death():
	if interaction_entities.size(): interaction_entities[0].disable() if interaction_entities[0] is BaseNpc else interaction_entities[0].disable_input() 
	
	yield(Utility.pause(0.5), "completed")
	
	for child in get_children():
		if child is BaseEnemy:
			if child.is_boss:
				child.set_physics_process(false)
				child.play_animation(["Stand"], false)
#			elif child.aggro:
#				child._on_ResetAggro_timeout()
#				child.reset_values()
			
func enable_player() -> void:
	$Player.enable()
	
func disable_player() -> void:
	$Player.disable()

func add_interaction_entity(entity: Node2D) -> void:
	interaction_entities.append(entity)
	if interaction_entities.size() == 1: entity.enable_input()
		
func remove_interaction_entity(entity: Node2D) -> void:
	if entity == interaction_entities[0]: entity.disable_input()
	interaction_entities.erase(entity)
	if interaction_entities.size() > 0: interaction_entities[0].enable_input()

func disable_actual_entity() -> void:
	if interaction_entities.size():
		interaction_entities[0].disable_input()

func enable_actual_entity() -> void:
	if interaction_entities.size():
		interaction_entities[0].enable_input()
		
func reset_index_dialogues_npc(new_character: String) -> void:
	for child in get_children():
		if child is BaseNpc:
			child.reset_index_dialogues()
			
func entity_in_scouter_range(entity: KinematicBody2D) -> void:
	entities_in_scouter_range.append(entity)

func entity_out_scouter_range(entity: KinematicBody2D) -> void:
	entities_in_scouter_range.erase(entity)

func get_entities_in_scouter_range() -> void:
	yield(Utility.pause(0), "completed")
	for entity in entities_in_scouter_range: entity.sprite.visible = false
	Events.emit_signal("send_entities_in_scouter_range", entities_in_scouter_range)

func show_entities_sprite() -> void:
	for entity in entities_in_scouter_range: entity.sprite.visible = true

func check_collision_final_flash(ability_position: Vector2, hit_box_size: Vector2, direction: int) -> void:
	yield(Utility.pause(0), "completed")
	var body: Dummy = load(Paths.DUMMY_COLLISION).instance().init(ability_position, hit_box_size, direction)
	add_child(body)
	body.enable()
	Events.emit_signal("send_collision_final_flash", yield(Events, "is_colliding"))
	remove_child(body)

func show_damage_label(position: Vector2, damage: int):
	add_child(damage_label_scene.instance().init(position, damage))
