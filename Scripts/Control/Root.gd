extends Node

var player: Player = load(Paths.PLAYER).instance()
var world_map: WorldMap = load(Paths.WORLD_MAP).instance()

var local_game_data: GameData.SaveFile
var local_character_data: GameData.Character
var local_area_data: Dictionary = {}
var actual_map: BaseMap
var entities_handler: EntitiesHandler
var area: String = ""
var zone: String = ""
var original_sprite_position: Vector2

func _ready() -> void:
	Events.connect("update_state_item", self, "update_state_item")
	Events.connect("update_state_mission", self, "update_state_mission")
	Events.connect("enter_world_map", self, "enter_world_map")
	Events.connect("change_map", self, "leave_map_walking")
	Events.connect("update_map_data", self, "update_map_data")
	Events.connect("update_temporary_data", self, "update_temporary_data")
	Events.connect("unlock_character", self, "unlock_character")
	Events.connect("load_state_item", self, "load_state_item")
	Events.connect("load_state_npc_mission", self, "load_state_npc_mission")
	Events.connect("exit_world_map", self, "exit_world_map")
	Events.connect("ask_is_world_map_actual_map", self, "is_world_map_actual_map")
	Events.connect("save_game", self, "save_game")
	Events.connect("close_dialogue_box", self, "close_dialogue_box")
	Events.connect("load_character", self, "load_character")
	Events.connect("update_tutorial_data", self, "update_tutorial_data")
	Events.connect("back_to_title_screen", self, "back_to_title_screen")
	Events.connect("update_actual_character_data", self, "update_actual_character_data")
	Events.connect("show_zone", self, "show_zone")
	Events.connect("start_cutscene_post_event", self, "cutscene_handler")
	Events.connect("remove_player", self, "remove_player")
	Events.connect("ask_actual_area", self, "ask_actual_area")
	Events.connect("death", self, "game_over")
	
	local_game_data = FileManager.load_save_file() if FileManager.file_exists(Paths.SAVE) else GameData.get_new_save_file()
	local_character_data = FileManager.load_character_file(local_game_data.character)
	load_character(local_game_data.character, true)
	player.init()
	$Gui.init(local_game_data.tutorial, local_game_data.inventory)
	var last_map = local_game_data.map
	
	set_area(local_game_data.area)
	set_map(last_map)
	
	var event_occuring: bool = local_area_data.get(last_map).get("Event Occurring")
	var actual_event: int = local_area_data.get(last_map).get("Actual Event")
	
	if not actual_map.is_cutscene_event(event_occuring, actual_event):
		actual_map.load_map(event_occuring, actual_event)
		player.position = local_game_data.position
		entities_handler.add_child(player)
		$Gui.move_down()
		yield($Gui.show_transition(), "completed")
		$Gui.enable_menu()
	else:
		cutscene_handler(actual_map.get_event(actual_event))

func set_area(new_area: String) -> void:
	if area != new_area:
		if area: FileManager.update_local_maps_file(area, local_area_data)
		area = new_area
		local_area_data = FileManager.load_local_map_file(new_area)
		
func set_map(map_name: String, walking: bool = false) -> void:
	if actual_map: actual_map.queue_free()
	actual_map = load(Paths.MAPS_FOLDER + Paths.KEY_TO_SCENE[area]["Folder"] + Paths.KEY_TO_SCENE[area][map_name] + ".tscn").instance()
	set_camera_bounds()
	entities_handler = actual_map.get_node("YSort")
	add_child(actual_map)

func is_world_map_actual_map():
	yield(Utility.pause(0), "completed")
	Events.emit_signal("response_is_world_map_actual_map", world_map.is_inside_tree())
	
func set_camera_bounds() -> void:
	player.get_node("Camera").limit_left = actual_map.limit_left
	player.get_node("Camera").limit_right = actual_map.limit_right
	player.get_node("Camera").limit_bottom = actual_map.limit_bottom
	player.get_node("Camera").limit_top = actual_map.limit_top

func show_zone() -> void:
	var new_zone: String = actual_map.zone if actual_map else world_map.zone
	if new_zone != zone:
		zone = new_zone
		$Gui.open_interface("NameZone", zone)
		
func leave_map_walking(new_map: String, position: Vector2, direction: int, new_direction = null) -> void:
	$Gui.level_up_in_queue = true
	$Gui.disable_menu()
	entities_handler.disable_entities()
	player.enable_change_map(direction)
	yield($Gui.fade_transition(), "completed")
	player.enable_change_map(Direction.Directions.NONE)
	entities_handler.remove_child(player)
	set_map(new_map)
	
	var event_occuring: bool = local_area_data.get(actual_map.map_name).get("Event Occurring")
	var actual_event: int = local_area_data.get(actual_map.map_name).get("Actual Event")
	
	if not actual_map.is_cutscene_event(event_occuring, actual_event):
		actual_map.load_map(event_occuring, actual_event)
		enter_map_walking(position, new_direction if new_direction else direction)
	else: 
		yield(cutscene_handler(actual_map.get_event(actual_event)), "completed")
		$Gui.level_up_in_queue = false
		
func enter_map_walking(position: Vector2, direction: int) -> void:
	player.position = position
	entities_handler.add_child(player)
	player.enable_change_map(direction)
	yield($Gui.show_transition(), "completed")
	player.end_change_map()
		
	yield(Utility.pause(0.1), "completed")
	entities_handler.enable_player()

	yield(Utility.pause(0.15), "completed")
	
	$Gui.enable_menu()
	$Gui.level_up_in_queue = false
	Events.emit_signal("start_level_up")

func cutscene_handler(event: CutsceneEvent) -> void:
	var completed: bool = false
	
	var cutscene_info: CutsceneEvent.CutsceneInfo = event.get_start_info()
	yield(start_cutscene(cutscene_info), "completed")
	yield(event.exec(CutsceneEvent.PlayerInfo.new(player.position, player.sprite.animation, player.sprite.flip_h)), "completed") if cutscene_info.get_type() == "playing" and not cutscene_info.fade_transition() else yield(event.exec(), "completed")
	
	while not completed:
		cutscene_info = event.get_end_info()
		if cutscene_info.get_type() == "ending":
			completed = true
			end_cutscene(cutscene_info)
		else:
			yield(start_cutscene(cutscene_info), "completed")
			event = actual_map.get_event(local_area_data[actual_map.map_name]["Actual Event"])
			yield(event.exec(), "completed")
			
func start_cutscene(info: CutsceneEvent.CutsceneInfo) -> void:
	match GameData.get_type():
		"entering":
			player.end_change_map()
			if not GameData.is_this_map():
				set_area(GameData.get_new_area())
				set_map(GameData.get_new_map())
			yield($Gui.move_up(), "completed")

		"playing":
			$Gui.level_up_in_queue = true
			$Gui.disable_menu()
			$Gui.move_up()
			entities_handler.disable_entities()
			
			if GameData.is_this_map():
				yield(Utility.pause(0), "completed")
				if GameData.fade_transition():
					yield($Gui.fade_transition(), "completed")	
				player.visible = false
			else:
				yield($Gui.fade_transition(), "completed")
				remove_player()
				set_area(GameData.get_new_area())
				set_map(GameData.get_new_map())
				
		"continue":
				yield($Gui.fade_transition(), "completed")
				set_area(GameData.get_new_area())
				set_map(GameData.get_new_map())

func remove_player() -> void:
	entities_handler.remove_child(player)
	
func end_cutscene(info: CutsceneEvent.CutsceneEndInfo) -> void:
	if not GameData.is_this_map():
		yield($Gui.fade_transition(), "completed")
		set_area(GameData.get_new_area())
		set_map(GameData.get_new_map())
		
	player.position = GameData.get_position()
	player.direction = GameData.get_direction()
	player.play_animation("Stand")
	player.get_node("Camera").current = true
	player.get_node("Camera").smoothing_enabled = false
	player.visible = true #utile nel caso finisca una cutscene triggerata da un'entrata in una mappa, la cui azione mette il giocatore invisibile
	entities_handler.add_child(player)
	
	if not GameData.is_this_map(): yield($Gui.show_transition(), "completed")

	$Gui.move_down()
	$Gui.enable_menu()
	entities_handler.enable_player()
	player.get_node("Camera").smoothing_enabled = true
	actual_map.load_map(local_area_data[actual_map.map_name]["Event Occurring"], local_area_data[actual_map.map_name]["Actual Event"])
	
func enter_world_map() -> void:
	$Gui.level_up_in_queue = true
	$Gui.disable_menu()
	entities_handler.disable_entities()
	
	original_sprite_position = player.sprite.position
	player.play_animation("Enter Map")
	
	yield(Utility.pause(0.25), "completed")
	
	AudioManager.stop_music()
	AudioManager.play_music("WorldMap1")
	yield(Utility.animate(player.sprite, "position",  Vector2(0, 0), Vector2(0, -140), 0.4), "completed")

	$Gui.fade_transition()
	yield(Utility.animate(player.sprite, "position", Vector2(0, -140), Vector2(0, -350), 0.6), "completed")
	
	$Gui.hide()
	player.disable_smoothing()
	entities_handler.remove_child(player)
	actual_map.queue_free()
	actual_map = null
	
	add_child(world_map)
	AudioManager.play_music(world_map.music_path)
	world_map.init(local_game_data.character, area)
	
	show_zone()
	yield($Gui.show_transition(), "completed")
	$Gui.enable_menu()
	
func exit_world_map(new_area: String, new_map: String, position: Vector2) -> void:
	$Gui.disable_menu()
	yield($Gui.fade_transition(), "completed")
	
	remove_child(world_map)
	world_map.reset()
	
	set_area(new_area)
	set_map(new_map)
	
	var event_occuring: bool = local_area_data[actual_map.map_name]["Event Occurring"]
	var actual_event: int = local_area_data[actual_map.map_name]["Actual Event"]
	
	if not actual_map.is_cutscene_event(event_occuring, actual_event):
		actual_map.load_map(event_occuring, actual_event)
		entities_handler.add_child(player)
		player.position = position

		$Gui.show()
		$Gui.show_transition()
		
		yield(Utility.animate(player.sprite, "position", Vector2(0, -300), Vector2(0, -165), 0.45), "completed")
		player.play_animation("Enter Map", true)
		yield(Utility.animate(player.sprite, "position", Vector2(0, -165), original_sprite_position, 0.55), "completed")
		
		player.play_animation("Stand")
		entities_handler.enable_player()
		player.enable_smoothing()
		$Gui.enable_menu()
		$Gui.level_up_in_queue = false
		Events.emit_signal("start_level_up")
	else:
		cutscene_handler(actual_map.get_event(actual_event))
	
func close_dialogue_box() -> void:
	match $Gui.dialogue_type:
		"Interaction": entities_handler.end_npc_dialogue()
		"Cutscene": actual_map.close_dialogue_box()
	
	$Gui.dialogue_type = ""
	
func load_character(character: String, first_load: bool = false) -> void:
	if not first_load:
		local_character_data.stats = player.stats
		FileManager.update_local_characters_file(player.character_name, local_character_data)
	
	local_character_data = FileManager.load_local_characters_file(character)
	local_game_data.character = character
	#actual_map.update_npc(local_character_data)
	if not first_load:
		player.reset()
	player.load_character(character, local_character_data)
	$Gui.bars_init(character, local_character_data.stats)

func game_over() -> void:
	AudioManager.play_music("Death")
	yield(Utility.pause(1.5), "completed")
	yield($Gui.fade_transition(), "completed")
	$Gui.move_up()
	$Gui.hide_boss_bar()
	entities_handler.remove_child(player)
	set_area("Other World")
	set_map("North Kai's Planet")
	player.position = Vector2(-72, 20)
	entities_handler.add_child(player)
	player.sprite.flip_h = false
	player.sprite.play("Halo")
	yield(Utility.pause(1.5), "completed")
	yield($Gui.show_transition(), "completed")
	Events.emit_signal("open_interface", "GameOver", [])
	
func update_map_data(new_data: Dictionary) -> void:
	var temp_data: Dictionary
	for current_area in new_data.keys():
		temp_data = FileManager.load_local_map_file(current_area) if current_area != area else local_area_data
		for map in new_data[current_area].keys():
			temp_data[map]["Actual Event"] = new_data[current_area][map]["Actual Event"]
			temp_data[map]["Event Occurring"] = new_data[current_area][map]["Event Occurring"]
		
		if current_area != area:
			FileManager.update_local_maps_file(current_area, temp_data)

func update_tutorial_data(name_field: String) -> void:
	local_game_data.tutorial[name_field] = false

func load_state_item() -> void:
	if local_area_data[actual_map.map_name].has("Items"):
		entities_handler.set_state_items(local_area_data[actual_map.map_name]["Items"])
		
func update_state_item(id: int) -> void:
	local_area_data[actual_map.map_name]["Items"][id] = false

func load_state_npc_mission() -> void:
	if local_area_data[actual_map.map_name].has("Npcs"):
		entities_handler.set_state_mission_npcs(local_area_data[actual_map.map_name]["Npcs"])

func update_state_mission(name_npc: String, state: String) -> void:
	local_area_data[actual_map.map_name]["Npcs"][name_npc] = state
	
func update_actual_character_data() -> void:
	local_character_data.stats = player.stats
	FileManager.update_local_characters_file(player.character_name, local_character_data)

func unlock_character(name: String) -> void:
	var local_characters_unlocked_data: Dictionary = FileManager.load_characters_unlocked_file()
	local_characters_unlocked_data[name] = true
	FileManager.update_local_characters_unlocked_file(local_characters_unlocked_data)
	
func update_temporary_data(new_data: Dictionary, add: bool = true) -> void:
	var temp_data: Dictionary
	for current_area in new_data.keys():
		temp_data = FileManager.load_local_map_file(current_area) if current_area != area else local_area_data
		for map in new_data[current_area].keys():
			for key in new_data[current_area][map].keys():
				if add:
					if key == "Items":
						if not temp_data[map].has(key):
							temp_data[map][key] = []
						for i in range(0, new_data[current_area][map][key]):
							temp_data[map][key].append(true)
					else:
						if not temp_data[map].has(key):
							temp_data[map][key] = {}
						for value in new_data[current_area][map][key]:
							temp_data[map][key][value] = new_data[current_area][map][key][value]
				else:
					if key == "Items":
						var size: int = local_area_data[map][key].size() - 1
						for i in range(size , size - new_data[current_area][map][key], -1):
							temp_data[map][key].remove(i)
						if temp_data[map][key].empty():
							temp_data[map].erase(key)
					else:
						for value in new_data[current_area][map][key]:
							temp_data[map][key].erase(value)
						if temp_data[map][key].empty():
							temp_data[map].erase(key)
			
		if current_area != area:
			FileManager.update_local_maps_file(current_area, temp_data)
			
				
func save_game() -> void:
	local_game_data.position = player.position
	local_game_data.inventory = $Gui.inventory
	local_game_data.map = actual_map.map_name
	local_game_data.area = area
	FileManager.update_local_maps_file(local_game_data.area, local_area_data)
	update_actual_character_data()
	world_map.save()
	FileManager.save_game(local_game_data)

func back_to_title_screen() -> void:
	AudioManager.stop_music()
	get_tree().change_scene(Paths.TITLESCREEN)

func ask_actual_area() -> void:
	yield(Utility.pause(0), "completed")
	Events.emit_signal("send_actual_area", area)
