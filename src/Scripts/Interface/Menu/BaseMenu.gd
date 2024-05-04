extends Control

onready var actual_interface: Control = $Character

var character: String
var inventory: GameData.Inventory

func _ready() -> void:
	rect_scale *= Settings.resolution
	Events.connect("disable_input_menu", self, "disable_input")
	Events.connect("enable_input_menu", self, "enable_input")

func init(character: String, inventory: GameData.Inventory) -> void:
	self.character = character
	self.inventory = inventory
	yield(open_menu(), "completed")
	
func _input(event: InputEvent) -> void:
	save_data()
	if Input.is_action_just_pressed("open_menu"):
		disable_input()
		AudioManager.play_interface_sound("ChangeOption")
		Events.emit_signal("fade")
		yield(Events, "fade_completed")
		Events.emit_signal("close_full_screen_interface")
	elif Input.is_action_just_pressed("move_left"): yield(open_menu("Left"), "completed")
	elif Input.is_action_just_pressed("move_right"): yield(open_menu("Right"), "completed")
	
func open_menu(direction: String = "") -> void:
	disable_input()
	
	if direction:
		AudioManager.play_interface_sound("ChangeOption")
		var option = "Previous" if direction == "Left" else "Next"
		get_node(option + "Option").select()
		Events.emit_signal("fade")
		yield(Events, "fade_completed")
		get_node(option + "Option").unselect()
		actual_interface.queue_free()
		actual_interface = load(Paths.MENU_FOLDER + actual_interface.options[option] + ".tscn").instance()
		add_child(actual_interface)
	
	if "Status" in actual_interface.get_filename():
		actual_interface.init(character)
	elif "Inventory" in actual_interface.get_filename():
		actual_interface.init(inventory)

	$PreviousOption.update_label(actual_interface.options["Previous"])
	$NextOption.update_label(actual_interface.options["Next"])
	Events.emit_signal("show")
	yield(Events, "show_completed")
	enable_input()
	actual_interface.enable_input()

func disable_input() -> void:
	set_process_input(false)

func enable_input() -> void:
	set_process_input(true)
	
func save_data() -> void:
	if Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right"):
		if "Inventory" in actual_interface.get_filename():
			inventory = actual_interface.inventory
		elif "Settings" in actual_interface.get_filename():
			actual_interface.save_settings()
	elif Input.is_action_just_pressed("open_menu"):
		if "Inventory" in actual_interface.get_filename():
			Events.emit_signal("update_inventory", actual_interface.inventory)
		else:
			Events.emit_signal("update_inventory", inventory)
			if "Settings" in actual_interface.get_filename():
				actual_interface.save_settings()
	
