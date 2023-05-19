extends Spatial

class_name WorldMap

var music_path = "WorldMap2"
var map_name = "World Map"
var zone = "The World"
var local_world_map_data = FileManager.load_file(Paths.MAPS  + "WorldMap.save")

func _init() -> void:
	Events.connect("update_world_map", self, "update_area")
	Events.connect("set_goals", self, "set_goals")
	Events.connect("reset_goals", self, "reset_goals")
	Events.connect("exit_world_map", self, "exit_world_map")
	Events.connect("name_area_world_map", self, "show_name_area")
	Events.connect("enable_world_map", self, "enable_world_map")
	Events.connect("disable_world_map", self, "disable_world_map")

func _ready() -> void:
	$Player/Minimap.translation.x = 135 * (OS.get_window_size().x / OS.get_window_size().y)
	
func init(sprite_path: String, player_coords: Vector2, player_minimap_coords: Vector2) -> void:
	$Player.init(sprite_path, player_coords, Vector3(player_minimap_coords.x, player_minimap_coords.y, 3.5))
	
	var file_keys: Array = local_world_map_data.keys()
	file_keys.erase("Name")
	for key in file_keys:
		if local_world_map_data[key]["unlocked"]:
			$Player/Minimap/Minimap.get_child(int(key)).visible = true
			$Icons.get_child(int(key)).visible = true
			$Areas.get_child(int(key)).get_child(0).disabled = false
		if local_world_map_data[key]["goal"]:
			$Player/Minimap/Minimap.get_child(int(key)).play("goal")
			
	for child in $Areas.get_children():
		child.init()
	
func reset() -> void:
	$Player.reset()
	for child in $Icons.get_children():
		child.rotation_degrees.y = 0
	for child in $Areas.get_children():
		child.get_node("Command").rotation_degrees.y = 0

func set_goals(icons: Array) -> void:
	for icon in icons:
		$Player/Minimap/Minimap.get_child(icon).play("goal")
		local_world_map_data[str(icon)]["goal"] = true

func reset_goals(icons: Array) -> void:
	for icon in icons:
		$Player/Minimap/Minimap.get_child(icon).play("default")
		local_world_map_data[str(icon)]["goal"] = false
		
func save() -> void:
	FileManager.update_file(Paths.MAPS + "/WorldMap.save", local_world_map_data)
	
func update_area(index: int, val: bool) -> void:
	local_world_map_data[str(index)]["unlocked"] = val

	$Player/Minimap/Minimap.get_child(index).visible = val
	$Icons.get_child(index).visible = val
	$Areas.get_child(index).get_child(0).disabled = not val

func exit_world_map(name_area: String, map: String, position: Vector2) -> void:
	$Player.set_physics_process(false)
	
func show_name_area(name_area: String) -> void:
	if name_area:
		var length: float = (30 - name_area.length())/2
		var space: String = ""
		for i in range(0, length):
			space += " "
		name_area = space + name_area
	$Player/NameArea/Viewport/Label.text = name_area
	
func _on_South_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.z = $North.translation.z + 0.1
	$Player/Minimap/Minimap/Player.translation.y = 0.51

func _on_North_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.z = $South.translation.z - 0.1
	$Player/Minimap/Minimap/Player.translation.y = 0.02

func _on_West_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.x = $East.translation.x - 0.1
	$Player/Minimap/Minimap/Player.translation.x = 0.65
	
func _on_East_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.x = $West.translation.x + 0.1
	$Player/Minimap/Minimap/Player.translation.x = -0.035

func enable_world_map() -> void:
	$Player.set_physics_process(true)
	if $Player/NameArea/Viewport/Label.text:
		$Areas.get_node($Player/NameArea/Viewport/Label.text.strip_edges()).set_process_input(true)

func disable_world_map() -> void:
	$Player.set_physics_process(false)
	if $Player/NameArea/Viewport/Label.text:
		$Areas.get_node($Player/NameArea/Viewport/Label.text.strip_edges()).set_process_input(false)
