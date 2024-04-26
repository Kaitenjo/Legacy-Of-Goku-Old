extends Area

export var name_area: String = ""
export var area: String = ""
export var position: Vector2 = Vector2()

var up: bool = true
var tween: Tween

func _ready() -> void:
	move_label()
	
func init() -> void:
	set_entities()
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		_on_Area_body_exited(KinematicBody.new())
		Events.emit_signal("exit_world_map", name_area, area, position)

func move_label() -> void:
	tween = Tween.new()
	yield(Utility.animate($Command, "translation", $Command.translation, Vector3($Command.translation.x, $Command.translation.y + (-0.01 if up else 0.01), $Command.translation.z), 0.75, tween), "completed")
	up = not up
	move_label()
	
func _on_Area_body_entered(body: KinematicBody2D) -> void:
	set_entities(true, name_area)

func _on_Area_body_exited(body: KinematicBody) -> void:
	set_entities()

func set_entities(enter: bool = false, name_area: String = ""):
	$Command.visible = enter
	set_process_input(enter)
	tween.set_active(enter)
	Events.emit_signal("name_area_world_map", name_area)
	

