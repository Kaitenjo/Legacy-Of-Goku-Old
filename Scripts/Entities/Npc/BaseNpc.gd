extends BaseEntity
class_name BaseNpc

var dialogues: Dictionary
var type: String = ""
var icon
var sprite_name
var navigation: Navigation2D
var i: int = 0
var areas_entered: Array = []
var player: Player
var mission: Mission

func _ready():
	$CommandLabel/Control.init(type)
	add_child(state_timer)
	states.connect("state_changed", state_timer, "state_changed")
	states.start()
	disable_input()
	
func init(name: String, position: Vector2, navigation: Navigation2D, dialogues: Dictionary, path: Array = [], type: String = "Ally", random_walk: bool = false) -> BaseNpc:
	self.position = position
	self.dialogues = dialogues
	self.type = type
	self.navigation = navigation
	set_name(name.split("/")[0])
	
	self.icon = Utility.load_icon_texture(name)
	self.sprite_name = name
	sprite = Utility.load_sprite(name)
	sprite.set_name("Sprite")
	add_child(sprite)
	play_animation(["Stand"], false)
	states = $StateManager
	states.init(self, path, random_walk)
	return self

func load_state_mission(state: String) -> void:
	mission.load_state(state)

func set_mission(items_required: Dictionary, mission_dialogues: Dictionary, rewards: Dictionary, is_main_event: bool, post_main_mission: Object = null) -> void:
	mission = Mission.new(name, items_required, mission_dialogues, rewards, is_main_event, post_main_mission)

func _input(event):
	if Input.is_action_just_pressed("interaction") and areas_entered[0] == Direction.get_opposite_direction(player.direction):
		disable()
		direction = areas_entered[0]
		
		if not mission or mission.get_state() == "Completed":
			var key: String = player.character_name if dialogues.has(player.character_name) else "Default"
			open_dialogue(dialogues[key][i])
			i = 0 if i + 1 == dialogues[key].size() else i + 1
		else:
			if mission.get_state() == "Start":
				open_dialogue(mission.get_start_dialogues())
				mission.update_state()
			elif mission.get_state() == "Progress":
				Events.emit_signal("check_items_required", mission.get_items_required())
				var temp_dialogue: String = dialogue_builder(mission.get_items_required())
				if temp_dialogue:
					open_dialogue([temp_dialogue])
				else:
					mission.update_state()
					mission.main_mission_completed() if mission.is_main_event() else open_dialogue(mission.get_completed_dialogues())

func open_dialogue(dialogue: Array) -> void:
	Events.emit_signal("open_interface", "Dialogue", [icon, dialogue, type, direction == 1, "Interaction"])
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
	
func enable_input() -> void:
	$CommandLabel/Control.show()
	set_process_input(true)

func disable_input() -> void:
	$CommandLabel/Control.hide()
	set_process_input(false)

func enable_process() -> void:
	set_physics_process(true)
	states.current_state.resume()

func disable_process() -> void:
	set_physics_process(false)
	
func enable():
	enable_process()
	enable_input()
	state_timer.resume()

func disable():
	disable_process()
	disable_input()
	state_timer.pause()
	play_animation(["Stand"])

func reset_index_dialogues():
	i = 0
	
func set_direction(new_direction: int) -> void:
	direction = new_direction
	play_animation(states.current_state.animations, false)

#AreaRegion
func _on_InteractionArea_body_entered(body: Player) -> void:
	Events.emit_signal("player_entered", self)
	
func _on_InteractionArea_body_exited(body: Player) -> void:
	Events.emit_signal("player_exited", self)

func _on_Down_body_entered(body: Player) -> void:
	add(Direction.Directions.DOWN, body)

func _on_Down_body_exited(body: Player) -> void:
	erase(Direction.Directions.DOWN)
	
func _on_Left_body_entered(body: Player) -> void:
	add(Direction.Directions.LEFT, body)

func _on_Left_body_exited(body: Player) -> void:
	erase(Direction.Directions.LEFT)
	
func _on_Right_body_entered(body: Player) -> void:
	add(Direction.Directions.RIGHT, body)

func _on_Right_body_exited(body: Player) -> void:
	erase(Direction.Directions.RIGHT)
	
func _on_Up_body_entered(body: Player) -> void:
	add(Direction.Directions.UP, body)
	
func _on_Up_body_exited(body: Player) -> void:
	erase(Direction.Directions.UP)

func add(npc_direction: int, player: Player) -> void:
	self.player = player
	areas_entered.append(npc_direction)

func erase(npc_direction: int) -> void:
	for area in areas_entered:
		if npc_direction == area:
			areas_entered.erase(area)
			break
			
func bounds_exited(body: BaseNpc):
	#To handle another npc inside the area of this npc
	if body == self:
		states.bounds_exited()
#EndAreaRegion

func map_entity_scouter() -> BaseEntity.MappedEntity:
	return BaseEntity.MappedEntity.new(sprite_name, get_global_transform_with_canvas().origin, "Npc", Info.get_computer_data().get(sprite_name), sprite.animation, sprite.flip_h)
