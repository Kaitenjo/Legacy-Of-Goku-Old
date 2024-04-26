extends CanvasLayer

onready var change_character_scene: PackedScene = load(Paths.CHANGE_CHARACTER)
onready var checkpoint_options_scene: PackedScene = load(Paths.CHECKPOINT_MENU)
onready var dialogue_box_scene: PackedScene = load(Paths.DIALOGUE_BOX)
onready var narrator_dialogue_box_scene: PackedScene = load(Paths.NARRATOR_DIALOGUE_BOX)
onready var name_zone_scene: PackedScene = load(Paths.NAME_ZONE)
onready var menu_scene: PackedScene = load(Paths.MENU)
onready var scouter_scene: PackedScene = load(Paths.SCOUTER)

var dialogue_type: String
var actual_interface: Control = null
var name_zone: Control
var actual_character: String
var tutorial: GameData.Tutorial
var inventory: GameData.Inventory
var level_up_in_queue: bool = false
const BAR_POSITIONS: Dictionary = {
	"2": {
		"Life": Vector2(51, 26),
		"Energy": Vector2(46, 61),
		"Experience": Vector2(41, 81),
		"EnemyLife": Vector2(11, 20)
	},
	"3": {
		"Life": Vector2(80, 41),
		"Energy": Vector2(61, 61),
		"Experience": Vector2(26, 86),
		"EnemyLife": Vector2(21, 30)
	}
}

func _ready() -> void:
	set_process_input(false)
	set_resolution()
	Events.connect("update_ux", self, "update_ux")
	Events.connect("check_open_level_up", self, "check_open_level_up")
	Events.connect("open_interface", self, "open_interface")
	Events.connect("check_items_required", self, "check_items_required")
	Events.connect("update_boss_bar_health", self, "update_boss_bar_health")
	Events.connect("hide_boss_bar", self, "hide_boss_bar")
	Events.connect("initialize_boss_bar", self, "initialize_boss_bar")
	Events.connect("fade", self, "fade_transition")
	Events.connect("show", self, "show_transition")
	Events.connect("close_interface", self, "close_interface")
	Events.connect("close_full_screen_interface", self, "close_full_screen_interface")
	Events.connect("save_game", self, "save_game")
	Events.connect("close_dialogue_box", self, "close_dialogue_box")
	Events.connect("update_inventory", self, "update_inventory")
	Events.connect("close_checkpoint", self, "close_checkpoint")
	Events.connect("close_name_zone", self, "close_name_zone")
	Events.connect("disable_gui", self, "disable_menu")
	update_ux(Settings.ux)

func set_resolution() -> void:
	for node in get_nodes(): node.rect_scale *= Settings.resolution

func get_nodes() -> Array:
	return [$PlayerBars, $BossBar, $Abilities]
	
func _input(event: InputEvent) -> void:
	if actual_interface: return
	if Input.is_action_just_pressed("open_menu"):
		set_process_input(false)
		menu()
	elif Input.is_action_just_pressed("open_scouter"):
		set_process_input(false)
		level_up_in_queue = true
		scouter()
	
func enable_menu():
	set_process_input(true)
	
func disable_menu():
	set_process_input(false)
	
func init(tutorial: GameData.Tutorial, inventory: GameData.Inventory):
	self.tutorial = tutorial
	self.inventory = inventory
	
func load_character(actual_character: String, character_stats: GameData.PlayerStats, sprite: String):
	self.actual_character = actual_character
	$PlayerBars.load_character(character_stats)
	$Abilities.load_character(actual_character, sprite)
	
func show() -> void:
	for node in [$PlayerBars, $Abilities]:
		node.visible = true

func hide() -> void: 
	for node in [$PlayerBars, $Abilities]:
		node.visible = false

func move_off_screen() -> void:
	$Abilities.move_off_screen()
	yield($PlayerBars.move_off_screen(), "completed")

func move_on_screen() -> void:
	$Abilities.move_on_screen()
	yield($PlayerBars.move_on_screen(), "completed")

func fade_transition() -> void: 
	yield($ScreenTransition.fade(), "completed")

func show_transition() -> void: 
	yield($ScreenTransition.show(), "completed")

func disable_entities() -> void: 
	Events.emit_signal("disable_entities")
	Events.emit_signal("disable_world_map")

func enable_entities() -> void: 
	Events.emit_signal("enable_entities")
	Events.emit_signal("enable_world_map")

func open_interface(type: String, data):
	if type == "NameZone": show_name_area(data)
	else:
		level_up_in_queue = true
		match type:
			"LevelUp": level_up(data)
			"CheckPoint": checkpoint()
			"Dialogue": open_dialogue_box(data)
			"ObtainedItem": obtained_item(data)
			"ChangeCharacter": change_character()
			"GameOver": game_over()
			"Tutorial": open_tutorial(data)
		
func close_interface() -> void: 
	if actual_interface:
		actual_interface.queue_free()
		actual_interface = null

func close_checkpoint() -> void: 
	enable_entities()
	close_interface()
	level_up_in_queue = false
	Events.emit_signal("start_level_up")
	
func checkpoint() -> void: 
	disable_entities()
	AudioManager.play_interface_sound("OpenInterface")
	actual_interface = checkpoint_options_scene.instance()
	add_child(actual_interface)

func show_name_area(name) -> void:
	close_name_zone()
	name_zone = name_zone_scene.instance().init(name)
	add_child(name_zone)

func close_name_zone() -> void: 
	if name_zone:
		name_zone.queue_free()
		name_zone = null
		
func open_dialogue_box(data: Array):
	dialogue_type = data[4]
	
	actual_interface = dialogue_box_scene.instance() if data[0] != null else narrator_dialogue_box_scene.instance()
	add_child(actual_interface)
	actual_interface.init(data[0], data[2], data[3], data[1])

func close_dialogue_box() -> void: 
	close_interface()
	level_up_in_queue = false
	Events.emit_signal("start_level_up")
	
func level_up(data: Array) -> void:
	disable_entities()
	$PlayerBars.level_up(data[2], data[1], data[9], data[11])

	actual_interface = narrator_dialogue_box_scene.instance()
	add_child(actual_interface)
	actual_interface.init("", "Narrator", false, ["\n          " + actual_character + " has achieved level " + str(data[0]) + "!","                     Attribute Bonus\n               Health Points: " + str(data[9] - data[10]) + " -> " + str(data[9])  + "\n               Energy Points: " + str(data[11] - data[12]) + " -> " + str(data[11]) ,"                     Attribute Bonus\n                     Strength: " + str(data[3] - data[4]) + " -> " + str(data[3]) + "\n                       Power: " + str(data[5] - data[6]) + " -> " + str(data[5]) + "\n                   Endurance: " + str(data[7] - data[8]) + " -> " + str(data[7])])
	AudioManager.play_interface_sound("LevelUp")
	
	yield(Events, "close_dialogue_box")
	Events.emit_signal("update_experience_completed") #Used only for bossfights
	enable_entities()
	level_up_in_queue = false
	Events.emit_signal("start_level_up")

func obtained_item(data: Array) -> void:
	disable_entities()
	
	actual_interface = narrator_dialogue_box_scene.instance()
	add_child(actual_interface)
	actual_interface.init("", "Narrator", false, ["\n         You found a " + data[1]])
	AudioManager.play_interface_sound(data[2])
	
	yield(Events, "close_dialogue_box")
	Events.emit_signal("closed_new_item_dialogue_box")
	enable_entities()
	
	inventory[data[0]][data[1]] = inventory[data[0]][data[1]] + 1 if inventory[data[0]].has(data[1]) else 1
	level_up_in_queue = false
	Events.emit_signal("start_level_up")
	
func change_character() -> void: 
	AudioManager.play_interface_sound("OpenInterface")
	yield(fade_transition(), "completed")
	
	actual_interface = change_character_scene.instance()
	actual_interface.init(actual_character)
	add_child(actual_interface)
	
	yield(show_transition(), "completed")
	actual_interface.set_process_input(true)

func close_full_screen_interface() -> void: 
	close_interface()
	
	Events.emit_signal("ask_is_world_map_actual_map")
	if not yield(Events, "response_is_world_map_actual_map"): 
		for node in get_nodes(): node.visible = true
	yield(show_transition(), "completed")
	
	enable_entities()
	set_process_input(true)
	level_up_in_queue = false
	Events.emit_signal("start_level_up")

func menu() -> void: 
	disable_entities()
	AudioManager.play_interface_sound("OpenInterface")
		
	yield(fade_transition(), "completed")

	actual_interface = menu_scene.instance()
	add_child(actual_interface)
	actual_interface.init(actual_character, inventory)

func scouter() -> void:
	disable_entities()
	AudioManager.play_interface_sound("OpenScouter")

	yield(fade_transition(), "completed")
	for node in get_nodes(): node.visible = false
	actual_interface = scouter_scene.instance()
	add_child(actual_interface)
	actual_interface.init()
	
func update_inventory(inventory: GameData.Inventory) -> void:
	self.inventory = inventory
	
func open_tutorial(data: Array):
	if tutorial[data[0]]:
		tutorial[data[0]] = false
		disable_entities()
		
		actual_interface = narrator_dialogue_box_scene.instance()
		add_child(actual_interface)
		actual_interface.init("", "Narrator", false, data[1])
		AudioManager.play_interface_sound("TutorialDialog")
		
		yield(Events, "close_dialogue_box")
		Events.emit_signal("update_tutorial_data", data[0])
		enable_entities()
	level_up_in_queue = false
	Events.emit_signal("start_level_up")
	
func game_over() -> void: 
	Events.disconnect("close_dialogue_box", self, "close_dialogue_box") # To not trigger a level up after death
	actual_interface = narrator_dialogue_box_scene.instance()
	add_child(actual_interface)
	actual_interface.init("", "Narrator", false, ["\n                     You have died!"])
	yield(Events, "close_dialogue_box")
	yield(fade_transition(), "completed")
	Events.emit_signal("back_to_title_screen")
	
func save_game() -> void:
	actual_interface = narrator_dialogue_box_scene.instance()
	add_child(actual_interface)
	actual_interface.init("", "Narrator", false, ["\n                      Game Saved!"])
	AudioManager.play_interface_sound("ConfirmOption")
	
	yield(Events, "close_dialogue_box")
	enable_entities()
	level_up_in_queue = false
	Events.emit_signal("start_level_up")
	
func initialize_boss_bar(boss_life: int, boss_name: String):
	$BossBar.init(boss_life, boss_name)

func hide_boss_bar() -> void: 
	set_process_input(false)
	$BossBar.move_off_screen()

func update_boss_bar_health(val: int) -> void:
	$BossBar.update_health(val)
	
func check_items_required(items: GameData.Inventory) -> void:
	var check: bool = true
	var items_copy = items.clone()
	
	for category in ["consumable", "keys"]:
		if not items[category].empty():
			for item in items[category].keys(): 
				if inventory[category].has(item):
					if items[category][item] - inventory[category][item] <= 0:
						items[category].erase(item)
					else:
						items[category][item] -= inventory[category][item]
			
	if items.is_empty(): 
		for category in ["consumable", "keys"]:
			for item in items_copy[category].keys(): 
				inventory[category].erase(item)
				
func check_open_level_up(list: Array) -> void:
	list.append(level_up_in_queue)
	
func update_ux(val: bool) -> void:
	var type: String = "3" if val else "2"
	$PlayerBars/Life.texture_under = Utility.load_player_gui_texture(type + "/Empty bar")
	$PlayerBars/Life.texture_progress = Utility.load_player_gui_texture(type + "/Full Health Bar")
	$PlayerBars/Energy.texture_under = Utility.load_player_gui_texture(type + "/Empty Energy Bar")
	$PlayerBars/Energy.texture_progress = Utility.load_player_gui_texture(type + "/Full Energy Bar")
	$PlayerBars/Experience.texture_under = Utility.load_player_gui_texture(type + "/Empty Experience Bar")
	$PlayerBars/Experience.texture_progress = Utility.load_player_gui_texture(type + "/Full Experience Bar")
	$PlayerBars/TextureRect.texture = Utility.load_player_gui_texture(type + "/Remains")
	$BossBar/Life.texture_under = Utility.load_enemy_gui_texture(type + "/Boss empty bar")
	$BossBar/Life.texture_progress = Utility.load_enemy_gui_texture(type + "/BossFullBar")
	$BossBar/TextureRect.texture = Utility.load_enemy_gui_texture(type + "/ExternBossBar")
	$PlayerBars/Life.rect_position = BAR_POSITIONS[type]["Life"]
	$PlayerBars/Energy.rect_position = BAR_POSITIONS[type]["Energy"]
	$PlayerBars/Experience.rect_position = BAR_POSITIONS[type]["Experience"]
	$BossBar/Life.rect_position = BAR_POSITIONS[type]["EnemyLife"]

