extends BaseEntity
class_name BaseNpc

var icon: Texture
var i: int = 0
var dialogues: Dictionary = {}
var player: Player
var sprite_name: String
var vector: Vector2
var action_choosed: bool = false
var index_npc_round: int = 0
var npc_round_size: int = 0
var npc_round: Array = []
var increase: int = 25
var change_direction: bool = true
var last_movement: Dictionary = {"animation" : "", "direction" : 0}
var mission: Mission
var forbidden_area: bool = false
var areas_entered: Array = []
var character: String
var type: String

signal next_movement

func _ready() -> void:
	$CommandLabel/Control.init(type)
	set_physics_process(false)
	disable_input()
	
func init(sprite_name: String, icon: String, position: Vector2, direction: int, dialogues: Dictionary, name: String, type: String = "Ally") -> Node2D:
	self.position = position
	self.direction = direction
	self.dialogues = dialogues
	self.type = type
	set_name(name)
	
	self.icon = Utility.load_icon_texture(icon)
	self.sprite_name = sprite_name
	sprite = Utility.load_sprite(sprite_name)
	sprite.set_name("Sprite")
	add_child(sprite)
	play_animation(["Stand"], false)
	return self

func set_movement(increase: int, npc_round: Array = []) -> void:
	self.increase = increase
	self.npc_round = npc_round
	npc_round_size = npc_round.size()
	set_physics_process(true)

func load_state_mission(state: String) -> void:
	mission.load_state(state)
	
func set_mission(items_required: Dictionary, mission_dialogues: Dictionary, rewards: Dictionary, is_main_event: bool, post_main_mission: Object = null) -> void:
	self.mission = Mission.new(name, items_required, mission_dialogues, rewards, is_main_event, post_main_mission)
	
#func set_dialogues(new_dialogues: Dictionary, append: bool = false) -> void:
#	if append:
#		for new_dialogue in new_dialogues:
#			dialogues.append(new_dialogues)
#	else:
#		dialogues = new_dialogues
	
func _physics_process(delta: float) -> void:
	npc_round(delta) if npc_round_size else (random_walk(delta) if not forbidden_area else exit_forbidden_area(delta))

func npc_round(delta: float) -> void:
	move_and_collide(npc_round[index_npc_round].normalized() * increase * delta)
			
	if change_direction:
		direction = npc_round[index_npc_round + 1]
		change_direction = false
			
		play_animation(["Walk"] if npc_round[index_npc_round] != Vector2() else ["Stand"], false)
		$Timer.wait_time = npc_round[index_npc_round+2]
		$Timer.start()
		yield(self, "next_movement")
		
		index_npc_round = 0 if index_npc_round + 2 == npc_round_size - 1 else index_npc_round + 3
		change_direction = true
			
func random_walk(delta: float) -> void:
	if not action_choosed:
		action_choosed = true
		$Timer.wait_time = randf() + randf()
		direction = Utility.random_int(0, 3)
		$Timer.start()
		last_movement["animation"] = "Walk"
		last_movement["direction"] = direction
		play_animation([last_movement["animation"]], false)
		change_action()
		
	if move_and_collide(Direction.get_vector(direction) * increase * 0.75 * delta):
		$Timer.stop()
		emit_signal("next_movement")

func exit_forbidden_area(delta: float) -> void:
	direction = Direction.get_opposite_direction(direction)	
	move_and_collide(Direction.get_vector(direction) * increase * 0.75 * delta)
	last_movement["direction"] = direction
	play_animation([last_movement["animation"]], false)
	
func _on_Timer_timeout() -> void:
	emit_signal("next_movement")
		
func change_action() -> void:
	yield(self, "next_movement")
	set_physics_process(false)
	last_movement["animation"] = "Stand"
	play_animation([last_movement["animation"]], false)
	$Timer.wait_time = randf() + randf()
	$Timer.start()
	yield(self, "next_movement")
	set_physics_process(true)
	action_choosed = false

func enable_input() -> void:
	$CommandLabel/Control.show()
	set_process_input(true)

func disable_input() -> void:
	$CommandLabel/Control.hide()
	set_process_input(false)
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		if areas_entered[0]["Right Player Direction"] == player.direction:
			direction = areas_entered[0]["Direction to Turn"]
			$Timer.paused = true
			set_physics_process(false)
			disable_input()
			play_animation(["Stand"], false)
				
			var left_icon_position: bool = direction == 1
				
			if not mission or mission.get_state() == "Completed":
				var key: String = character if dialogues.has(character) else "Default"
				Events.emit_signal("open_interface", "Dialogue", [icon, dialogues[key][i], type, left_icon_position, "Interaction"])
				Events.emit_signal("open_npc_dialogue")
				
				i = 0 if i + 1 == dialogues[key].size() else i + 1
			else:
				if mission.get_state() == "Start":
					Events.emit_signal("open_interface", "Dialogue", [icon, mission.get_start_dialogues(), type, left_icon_position, "Interaction"])
					Events.emit_signal("open_npc_dialogue")
					mission.update_state()
				elif mission.get_state() == "Progress":
					Events.emit_signal("check_items_required", mission.get_items_required())
					var temp_dialogue: String = dialogue_builder(mission.get_items_required())
					if temp_dialogue:
						Events.emit_signal("open_interface", "Dialogue", [icon, [temp_dialogue], type, left_icon_position, "Interaction"])
						Events.emit_signal("open_npc_dialogue")
					else:
						mission.update_state()
						if mission.is_main_event(): mission.main_mission_completed()
						else:
							Events.emit_signal("open_interface", "Dialogue", [icon, mission.get_completed_dialogues(), type, left_icon_position, "Interaction"])
							Events.emit_signal("open_npc_dialogue")


func dialogue_builder(items_checked: Dictionary) -> String:
	var new_dialogue: String = ""
	var missing_items: String = ""
	
	if not items_checked.empty():
		for category in items_checked:
			for key in items_checked.get(category):
				missing_items += str(items_checked.get(category).get(key)) + " " + key + ", "
		
		missing_items[missing_items.length() - 2] = "."
		for dialogue in mission.get_progress_dialogues():
			new_dialogue = new_dialogue + " " + dialogue if dialogue != "placeholder" else new_dialogue + " " + str(missing_items)
					
	return new_dialogue
	
func end_dialog() -> void:
	enable()
	enable_input()

func _on_Area2D_body_entered(body: KinematicBody2D) -> void:
	if character != body.character_name:
		character = body.character_name
		i = 0
	Events.emit_signal("player_entered", self)
	
func _on_Area2D_body_exited(body: KinematicBody2D) -> void:
	Events.emit_signal("player_exited", self)
	disable_input()

func _on_Down_body_entered(body: KinematicBody2D) -> void:
	add(Direction.Directions.UP, Direction.Directions.DOWN, body)

func _on_Down_body_exited(body: Player) -> void:
	erase(Direction.Directions.UP, Direction.Directions.DOWN)
	
func _on_Left_body_entered(body: Player) -> void:
	add(Direction.Directions.RIGHT, Direction.Directions.LEFT, body)

func _on_Left_body_exited(body: Player) -> void:
	erase(Direction.Directions.RIGHT, Direction.Directions.LEFT)
	
func _on_Right_body_entered(body: Player) -> void:
	add(Direction.Directions.LEFT, Direction.Directions.RIGHT, body)

func _on_Right_body_exited(body: Player) -> void:
	erase(Direction.Directions.LEFT, Direction.Directions.RIGHT)
	
func _on_Up_body_entered(body: Player) -> void:
	add(Direction.Directions.DOWN, Direction.Directions.UP, body)
	
func _on_Up_body_exited(body: Player) -> void:
	erase(Direction.Directions.DOWN, Direction.Directions.UP)

func add(player_direction: int, new_direction_npc: int, player: Player) -> void:
	self.player = player
	areas_entered.append({
		"Right Player Direction": player_direction,
		"Direction to Turn": new_direction_npc
	})

func erase(player_direction: int, new_direction_npc: int) -> void:
	for area in areas_entered:
		if player_direction == area["Right Player Direction"]:
			areas_entered.erase(area)

func _on_NpcCollision_area_entered(_area: Area2D) -> void:
	forbidden_area = true

func _on_NpcCollision_area_exited(_area: Area2D) -> void:
	forbidden_area = false

func disable() -> void:
	if npc_round_size:
		$Timer.paused = true
		set_physics_process(false)
		play_animation(["Stand"], false)

func enable() -> void:
	if npc_round_size:
		direction = npc_round[index_npc_round + 1]
		play_animation(["Walk"] if npc_round[index_npc_round] != Vector2() else ["Stand"], false)
		set_physics_process(true)
	elif last_movement.get("animation"):   #se l'ultima direzione è vuota, allora non è in random walk ma è fermo
		direction = last_movement.get("direction")
		play_animation([last_movement.get("animation")], false)
		if last_movement.get("animation") == "Walk":
			set_physics_process(true)
	$Timer.paused = false

func map_entity_scouter() -> EntityScouter.MappedEntity:
	return EntityScouter.MappedEntity.new(sprite_name, get_global_transform_with_canvas().origin, "Npc", Info.get_computer_data.get(sprite_name), sprite.animation, sprite.flip_h)
