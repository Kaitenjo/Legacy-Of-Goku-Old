extends KinematicBody

var up_direction: bool = true

func init(sprite_path: String, player_coords: Vector2, minimap_coords: Vector3) -> void:
	translation.x = player_coords.x
	translation.z = player_coords.y
	$Minimap/Minimap/Player.translation = minimap_coords
	var sprite: AnimatedSprite3D = load(Paths.SPRITE_WORLD_MAP_FOLDER + sprite_path + ".tscn").instance()
	sprite.set_name("Sprite")
	add_child(sprite)
	sprite.play()
	$Collision.disabled = false
	set_physics_process(true)

func reset() -> void:
	rotation_degrees.y = 0
	$Minimap/Minimap/Player.rotation_degrees.z = 0
	remove_child($Sprite)
	$Collision.disabled = true
	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_just_pressed("left_stick_left"):
		rotation_degrees.y += 2
		$Minimap/Minimap/Player.rotation_degrees.z += 2
		for child in get_parent().get_node("Icons").get_children():
			child.rotation_degrees.y += 2
		for child in get_parent().get_node("Areas").get_children():
			child.get_node("Command").rotation_degrees.y += 2
	
	elif Input.is_action_pressed("move_right") or Input.is_action_just_pressed("left_stick_right"):
		rotation_degrees.y -= 2
		$Minimap/Minimap/Player.rotation_degrees.z -= 2
		for child in get_parent().get_node("Icons").get_children():
			child.rotation_degrees.y -= 2
		for child in get_parent().get_node("Areas").get_children():
			child.get_node("Command").rotation_degrees.y -= 2
			
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_just_pressed("left_stick_up") or Input.is_action_just_pressed("left_stick_down"):
		var direction: Vector3 = Vector3()
		
		if Input.is_action_pressed("move_down") or Input.is_action_just_pressed("left_stick_down"):
			direction += transform.basis.z
			$Minimap/Minimap/Player.translation.x += (transform.basis.z.x/1.97) * 2.5
			$Minimap/Minimap/Player.translation.y -= (transform.basis.z.z/2.2) * 2.5
		elif Input.is_action_pressed("move_up") or Input.is_action_just_pressed("left_stick_up"):
			direction -= transform.basis.z
			$Minimap/Minimap/Player.translation.x -= (transform.basis.z.x/1.97) * 2.5
			$Minimap/Minimap/Player.translation.y += (transform.basis.z.z/2.2) * 2.5
		direction.normalized()
		move_and_slide(direction * 500, Vector3.UP)
	fly_animation()

func fly_animation() -> void:
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("left_stick_down"):
		up_direction = false
		if Input.is_action_pressed("move_left") or Input.is_action_pressed("left_stick_left"):
			$Sprite.flip_h = true
			$Sprite.play("Down 2")
		elif Input.is_action_pressed("move_right") or Input.is_action_pressed("left_stick_right"):
			$Sprite.flip_h = false
			$Sprite.play("Down 2")
		else:
			$Sprite.flip_h = false
			$Sprite.play("Down")
	elif Input.is_action_pressed("move_up")  or Input.is_action_pressed("left_stick_up"):
		up_direction = true
		if Input.is_action_pressed("move_left") or Input.is_action_pressed("left_stick_left"):
			$Sprite.flip_h = true
			$Sprite.play("Up 2")
		elif Input.is_action_pressed("move_right") or Input.is_action_pressed("left_stick_right"):
			$Sprite.flip_h = false
			$Sprite.play("Up 2")
		else:
			$Sprite.flip_h = false
			$Sprite.play("Up")
	else:
		if Input.is_action_pressed("move_left") or Input.is_action_pressed("left_stick_left"):
			$Sprite.flip_h = true
			$Sprite.play("Up 2" if up_direction else "Down 2")
		elif Input.is_action_pressed("move_right") or Input.is_action_pressed("left_stick_right"):
			$Sprite.flip_h = false
			$Sprite.play("Up 2" if up_direction else "Down 2")
		elif Input.is_action_just_released("move_left") or Input.is_action_just_released("move_right")  or Input.is_action_pressed("left_stick_left") or Input.is_action_pressed("left_stick_right"):
			$Sprite.flip_h = false
			$Sprite.play("Up" if up_direction else "Down")

