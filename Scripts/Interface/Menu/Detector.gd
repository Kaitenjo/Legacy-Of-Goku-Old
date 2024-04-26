extends Control

var entities_on_pointer: Array = []
var playing_sound: bool = false

func _ready() -> void:
	disable()
	
func _input(event) -> void:
	if Input.is_action_just_pressed("base_attack"):
		Events.emit_signal("change_scouter_interface", "WorldMap", [])
	elif Input.is_action_just_pressed("interaction"):
		$Pointer/Sprite.play("default")
		if entities_on_pointer.size():
			AudioManager.play_interface_sound("ScouterSelection")
			Events.emit_signal("change_scouter_interface", "Computer", entities_on_pointer[0].entity)
	elif Input.is_action_just_released("interaction"):
		$Pointer/Sprite.play("default", true)
	
func _physics_process(delta) -> void:
	var vector: Vector2 = Vector2.ZERO
	
	if Input.is_action_pressed("move_left"):
		vector += Vector2.LEFT
	if Input.is_action_pressed("move_right"):
		vector += Vector2.RIGHT
	if Input.is_action_pressed("move_up"):
		vector += Vector2.UP
	if Input.is_action_pressed("move_down"):
		vector += Vector2.DOWN
	
	if vector != Vector2.ZERO and not $Pointer.move_and_collide(vector * 800 * delta):
		if not playing_sound:
			AudioManager.play_interface_sound("ScouterMovement")
			playing_sound = true
		$AnimatedSprite.play("default", vector.x == -1) if vector.x else $AnimatedSprite.stop()
		$AnimatedSprite2.play("default", vector.y == 1) if vector.y else $AnimatedSprite2.stop()
	else: 
		stop_scouter()

func enable() -> void:
	set_physics_process(true)
	set_process_input(true)
	for node in $Effects.get_children():
		node.enable()

func disable() -> void:
	set_physics_process(false)
	set_process_input(false)
	stop_scouter()
	for node in $Effects.get_children():
		node.disable()

func stop_scouter() -> void:
	playing_sound = false
	AudioManager.stop_interface_sound("ScouterMovement")
	for node in [$AnimatedSprite, $AnimatedSprite2]: node.stop()
	
func reset() -> void:
	$Pointer/Sprite.play("default", true)
	
func _on_Area2D_area_entered(area: EntityScouter):
	entities_on_pointer.append(area)
	area.select()
	var size = entities_on_pointer.size()
	if size > 1: entities_on_pointer[size - 2].unselect()
	
func _on_Area2D_area_exited(area: EntityScouter):
	area.unselect()
	entities_on_pointer.erase(area)
	var size = entities_on_pointer.size()
	if size: entities_on_pointer[size - 1].select()
