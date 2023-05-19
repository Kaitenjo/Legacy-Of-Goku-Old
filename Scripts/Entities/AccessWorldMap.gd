extends StaticBody2D

export var player_coords: Vector2 = Vector2()
export var player_minimap_coords: Vector2 = Vector2()

func _ready() -> void:
	set_process_input(false)
	$CommandLabel/Control.init("Ally")
	
func enable_input() -> void:
	set_process_input(true)
	$CommandLabel/Control.show()
	
func disable_input() -> void:
	set_process_input(false)
	$CommandLabel/Control.hide()
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		disable_input()
		Events.emit_signal("enter_world_map", player_coords,  player_minimap_coords)

func _on_Access_body_entered(body: KinematicBody2D) -> void:
	enable_input()
	Events.emit_signal("player_entered", self)
	Events.emit_signal("open_interface", "Tutorial", ["MapAccessPoint", ["        Ahead is a World Map Sign.\n          You can fly high above the\n     ground and visit distant locations\n                   on the world map", "\n      Press The Q Button at the sign \n             to exit to the world map"]])

func _on_Access_body_exited(body: KinematicBody2D) -> void:
	disable_input()
	Events.emit_signal("player_exited", self)
