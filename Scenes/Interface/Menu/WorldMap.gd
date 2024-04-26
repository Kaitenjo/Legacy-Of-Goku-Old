extends Control

const positions: Dictionary = {
	"East District 439": Vector2(975, 430),
	"Master Roshi's Island": Vector2(1023, 495),
	"Northern Wilderness": Vector2(1005, 255),
	"Kami's Lookout": Vector2(315, 365),
	"West City": Vector2(504, 360)
}

func _ready():
	disable()
	Events.emit_signal("ask_actual_area")
	$Pointer.position = positions[yield(Events, "send_actual_area")]

func _input(event):
	if Input.is_action_just_pressed("base_attack"):
		Events.emit_signal("change_scouter_interface", "Detector", [])

func disable():
	set_process_input(false)
	for node in $Effects.get_children():
		node.disable()
		
func enable():
	set_process_input(true)
	for node in $Effects.get_children():
		node.enable()
		
func reset():
	pass

