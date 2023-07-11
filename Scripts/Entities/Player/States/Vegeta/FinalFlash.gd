extends AbilityRayState

func _init() -> void:
	animations = ["Final Flash"]
	ability_scene = load(Paths.FINAL_FLASH)
	charge_time = 0.36

func specific_enter() -> void:
	var direction_data = calculate_direction()
	ability = ability_scene.instance()
	ability.position = player.position + ability.init(player, direction_data[0],  player.direction, player.LAYER, 2)
	Events.emit_signal("check_collision_final_flash", ability.position, ability.collision_size, direction_data[0])
	ability.set_max_length(yield(Events, "send_collision_final_flash"))
	
	if not yield(player.wait(charge_time), "completed"): return
	
	if Input.is_action_pressed("kamehameha"):
		play_animation([animations[0] + " 2" + direction_data[1]])
		Events.emit_signal("add_entity_attack", ability)
		player.long_attack_use_energy()
		yield(Events, "enable_player")
	completed = true
