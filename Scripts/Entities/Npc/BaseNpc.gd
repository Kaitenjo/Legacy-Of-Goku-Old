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
var animate_scouter: bool
var active: bool = false

func _ready():
	$CommandLabel/Control.init(type)
	add_child(state_timer)
	machine_state.connect("state_changed", state_timer, "state_changed")
	machine_state.start()
	disable_input(true)
	
func init(name: String, position: Vector2, navigation: Navigation2D, dialogues: Dictionary, path: Array = [], type: String = "Ally", random_walk: bool = false, mission = null, exists_left_animation = false, animate_scouter: bool = true) -> BaseNpc:
	self.position = position
	self.dialogues = dialogues
	self.type = type
	self.navigation = navigation
	self.mission = mission
	self.exists_left_animation = exists_left_animation
	self.animate_scouter = animate_scouter
	set_name(name.split("/")[0])
	
	self.icon = Utility.load_icon_texture(name)
	self.sprite_name = name
	sprite = Utility.load_sprite(name)
	sprite.set_name("Sprite")
	add_child(sprite)
	play_animation("Stand", false)
	machine_state = $StateManager
	machine_state.init(self, path, random_walk)
	return self

func load_state_mission(state: String) -> void:
	mission.load_state(state)

func _input(event):
	if Input.is_action_just_pressed("interaction"):
		disable()
		direction = areas_entered[0]
		
		if not mission or mission.state == "Completed":
			var character: String = player.character_name if dialogues.has(player.character_name) else "Default"
			open_dialogue(dialogues.get(character)[i]) 
			i = 0 if i + 1 == dialogues[character].size() else i + 1
		else:
			if mission.state == "Start":
				open_dialogue(mission.get_start_dialogues())
				mission.update_state()
			elif mission.state == "Progress":
				Events.emit_signal("check_items_required", mission.items_required)
				var temp_dialogue: String = dialogue_builder(mission.items_required)
				if temp_dialogue:
					open_dialogue([temp_dialogue])
				else:
					mission.update_state()
					mission.main_mission_completed() if mission.is_main_event else open_dialogue(mission.get_completed_dialogues())

func open_dialogue(dialogue: Array) -> void:
	Events.emit_signal("open_interface", "Dialogue", [icon, dialogue, type, direction == 1, "Interaction"])
	Events.emit_signal("open_npc_dialogue")
	
func dialogue_builder(items_required: GameData.Inventory) -> String:
	if items_required.is_empty(): return ""
	
	var missing_items: String = ""
	for item in items_required.keys:
		missing_items += " " + item + ", "
	
	for item in items_required.consumable:
		missing_items += str(items_required.consumable.get(item)) + " " + item + ", "

	missing_items[missing_items.length() - 2] = "."
	var new_dialogue: String = ""
	for dialogue in mission.get_progress_dialogues():
		new_dialogue = new_dialogue + " " + dialogue if dialogue != "placeholder" else new_dialogue + " " + str(missing_items)

	return new_dialogue

# When entities handler is callign these methods they should not doing anything
# The real enable and disable operation is executed when the player direction change
# This explain the execute parameter 
func enable_input(execute = false) -> void:
	if not execute:
		active = true
		handle_first_input()
	else:
		$CommandLabel/Control.show()
		set_process_input(true)

func disable_input(execute = false) -> void:
	if not execute:
		active = false
	else:	
		$CommandLabel/Control.hide()
		set_process_input(false)

func handle_first_input():
	if areas_entered.size() == 1 and player: handle_input()

func handle_changed_input_area():
	if areas_entered.size() and player: handle_input()
	
func handle_input():
	if not active: return
	enable_input(true) if areas_entered[0] == Direction.get_opposite_direction(player.direction) else disable_input(true)

func enable_process() -> void:
	set_physics_process(true)
	machine_state.resume()

func disable_process() -> void:
	set_physics_process(false)
	
func enable():
	enable_process()
	state_timer.resume()

func disable():
	disable_process()
	disable_input(true)
	state_timer.pause()
	play_animation("Stand")

func reset_dialogues():
	i = 0
	
func set_direction(new_direction: int) -> void:
	direction = new_direction
	play_animation(machine_state.current_state.animation, false)

#AreaRegion
func _on_InteractionArea_body_entered(body: Player) -> void:
	self.player = body
	Events.connect("player_change_direction", self, "handle_input")
	Events.emit_signal("player_enter", self)
	
func _on_InteractionArea_body_exited(body: Player) -> void:
	self.player = null
	Events.disconnect("player_change_direction", self, "handle_input")
	Events.emit_signal("player_leave", self)
	disable_input(true)

func _on_Down_body_entered(_body: Player) -> void:
	add(Direction.Directions.DOWN)

func _on_Down_body_exited(_body: Player) -> void:
	erase(Direction.Directions.DOWN)
	
func _on_Left_body_entered(_body: Player) -> void:
	add(Direction.Directions.LEFT)

func _on_Left_body_exited(_body: Player) -> void:
	erase(Direction.Directions.LEFT)
	
func _on_Right_body_entered(_body: Player) -> void:
	add(Direction.Directions.RIGHT)

func _on_Right_body_exited(_body: Player) -> void:
	erase(Direction.Directions.RIGHT)
	
func _on_Up_body_entered(_body: Player) -> void:
	add(Direction.Directions.UP)
	
func _on_Up_body_exited(_body: Player) -> void:
	erase(Direction.Directions.UP)

func add(npc_direction: int) -> void:
	areas_entered.append(npc_direction)
	handle_first_input()

func erase(npc_direction: int) -> void:
	for area in areas_entered:
		if npc_direction == area:
			areas_entered.erase(area)
			handle_changed_input_area()
			break
			
func bounds_exited(body: BaseNpc):
	#To handle another npc inside the area of this npc
	if body == self:
		machine_state.bounds_exited()
#EndAreaRegion

func map_entity_scouter() -> ScouterData:
	return ScouterData.new(sprite_name, get_global_transform_with_canvas().origin, "Npc", ComputerInfo.get_npc_stats_data(sprite_name), sprite.animation, sprite.frame, sprite.flip_h, animate_scouter)
