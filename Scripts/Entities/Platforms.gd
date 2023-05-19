extends Node2D

var inside_up = false
var inside_down = false
var player 
var flying_sprite

func inizializza():
	player = get_parent().player
	set_process_input(false)
	
func _on_UpperPlatform_body_entered(_body):
	inside_up = true
	set_process_input(true)
	player.set_process_input(false)
	
func _on_LowerPlatform_body_entered(_body):
	inside_down = true
	set_process_input(true)
	player.set_process_input(false)
	
func _on_UpperPlatform_body_exited(_body):
	 inside_up = false
	 if not inside_down:
		 player.set_process_input(true)
	
func _on_LowerPlatform_body_exited(_body):
	inside_down = false 
	if not inside_up:
		player.set_process_input(true)

func _input(_event):
	if inside_up or inside_down:
		if Input.is_action_just_pressed("j"):
			set_process_input(false)
			player.set_physics_process(false)
			$player/Camera.current = true
			
			if inside_up:
				$player.position = $Superiore.position
			elif inside_down:
				$player.position = $Inferiore.position
				
			player.visible = false
			player.get_node("Camera").current = false
			$player.visible = true
			
			if inside_up:
				flying_sprite.play("Fly Left")
				$player.apply_impulse(Vector2(), Vector2(-6.5,4.5) * 37)
			elif inside_down:
				flying_sprite.play("Fly Right")
				$player.apply_impulse(Vector2(), Vector2(7, -5.6) * 35.5)
				
			$Timer.start()
			get_tree().get_root().get_node("Controllo").riproduci_suono("res://Tracks/Volo")

func _on_Timer_timeout():
	$player.sleeping = true
	$player.visible = false
	if inside_up:
		player.position = Vector2(1270.211914, 0.521677)
	else:
		player.position = Vector2(1453.773071, -125.063957)
	player.visible = true
	player.get_node("Camera").current = true
	player.set_physics_process(true)
	$player/Camera.current = false
	
func update_sprite(new_sprite):
	if flying_sprite != null:
		$player.remove_child(flying_sprite)
	flying_sprite = new_sprite
	$player.add_child(flying_sprite)
	
