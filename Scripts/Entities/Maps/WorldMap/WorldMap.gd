extends Spatial

class_name WorldMap

var music_path = "WorldMap2"
var map_name = "World Map"
var zone = "The World"
var data: Dictionary = FileManager.load_world_map_file()

func _init() -> void:
	Events.connect("update_world_map", self, "update_area")
	Events.connect("set_goals", self, "set_goals")
	Events.connect("reset_goals", self, "reset_goals")
	Events.connect("exit_world_map", self, "exit_world_map")
	Events.connect("name_area_world_map", self, "show_name_area")
	Events.connect("enable_world_map", self, "enable_world_map")
	Events.connect("disable_world_map", self, "disable_world_map")

func _ready() -> void:
	pass
#	$Player/Minimap.translation.x = 135 * (OS.get_window_size().x / OS.get_window_size().y)
	
func init(sprite_path: String, name_area: String) -> void:
	$Player.init(sprite_path, $Icons.get_node(name_area).translation, $Player/Minimap.get_node(name_area).translation)
	
	for area in data.keys():
		var area_data: GameData.WorldMapArea = data.get(area)
		if area_data.unlocked:
			$Player/Minimap.get_node(area).visible = true
			$Icons.get_node(area).visible = true
			$Areas.get_node(area).get_child(0).disabled = false
		if area_data.goal:
			$Player/Minimap.get_node(area).play("goal")
			
	for child in $Areas.get_children():
		child.init()
	
func reset() -> void:
	$Player.reset()
	for child in $Icons.get_children():
		child.rotation_degrees.y = 0
	for child in $Areas.get_children():
		child.get_node("Command").rotation_degrees.y = 0

func set_goals(areas: Array) -> void:
	for area in areas:
		$Player/Minimap.get_node(area).play("goal")
		data.get(area).goal = true

func reset_goals(areas: Array) -> void:
	for area in areas:
		$Player/Minimap.get_node(area).play("default")
		data.get(area).goal = false
		
func save() -> void:
	FileManager.update_world_map_file(data)
	
func update_area(area: String, val: bool) -> void:
	data.get(area).unlocked = val
	
	$Player/Minimap.get_node(area).visible = val
	$Icons.get_node(area).visible = val
	$Areas.get_node(area).get_child(0).disabled = not val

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
	$Player/Minimap/Player.translation.y = 0.51

func _on_North_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.z = $South.translation.z - 0.1
	$Player/Minimap/Player.translation.y = 0.02

func _on_West_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.x = $East.translation.x - 0.1
	$Player/Minimap/Player.translation.x = 0.65
	
func _on_East_body_entered(body: KinematicBody2D) -> void:
	$Player.translation.x = $West.translation.x + 0.1
	$Player/Minimap/Player.translation.x = -0.035

func enable_world_map() -> void:
	$Player.set_physics_process(true)
	if $Player/NameArea/Viewport/Label.text:
		$Areas.get_node($Player/NameArea/Viewport/Label.text.strip_edges()).set_process_input(true)

func disable_world_map() -> void:
	$Player.set_physics_process(false)
	if $Player/NameArea/Viewport/Label.text:
		$Areas.get_node($Player/NameArea/Viewport/Label.text.strip_edges()).set_process_input(false)
