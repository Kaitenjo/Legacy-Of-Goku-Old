extends Control

onready var actual_interface: BaseComputerMenu = $Detector

func _ready() -> void:
	disable()
	Events.connect("change_scouter_interface", self, "change_interface")
	Events.connect("send_entities_in_scouter_range", self, "set_entities")
	Events.emit_signal("get_entities_in_scouter_range")
	rect_scale = Settings.resolution

func init() -> void:
	load_interface()

func _input(event):
	if Input.is_action_just_pressed("open_scouter"):
		disable()
		AudioManager.play_interface_sound("OpenScouter")
		Events.emit_signal("fade")
		yield(Events, "fade_completed")
		Events.emit_signal("show_entities_sprite")
		Events.emit_signal("close_full_screen_interface")

func disable() -> void:
	set_process_input(false)
	actual_interface.disable()

func enable() -> void:
	set_process_input(true)
	actual_interface.enable()
	
func change_interface(type: String, data) -> void:
	AudioManager.play_interface_sound("ChangeScouterOption")
	yield(unload_interface(), "completed")
	actual_interface = get_node(type)
	if data: actual_interface.init(data)
	load_interface()

func unload_interface() -> void:
	disable()
	Events.emit_signal("fade")
	yield(Events, "fade_completed")
	actual_interface.disable_computer_effect()
	actual_interface.reset()
	actual_interface.visible = false
	
func load_interface() -> void:
	actual_interface.visible = true
	actual_interface.enable_computer_effect()
	Events.emit_signal("show")
	yield(Events, "show_completed")
	enable()

func set_entities(entities: Array) -> void:
	var val: int = FileManager.load_settings_file().zoom_camera
	var scale: Vector2 = Vector2(5.5, 5.5) if val == 0 else Vector2(5.5, 5.5) - (val * (Vector2(3, 3)) / 8)
	var entities_scouter_scenes = load(Paths.ENTITY_SCOUTER)
	for entity in entities:
		$Detector.add_child(entities_scouter_scenes.instance().init(entity.map_entity_scouter(), scale))
		
