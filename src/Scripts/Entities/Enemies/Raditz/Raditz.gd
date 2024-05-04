extends "res://Scripts/Entities/Enemies/BaseEnemy.gd"

var ki_blast_scene: PackedScene = load("res://Scenes/Entities/Abilities/KiBlast.tscn")
var ki_blast_reset: bool = true
var ki_blast_direction: int

func _physics_process(delta: float) -> void:
	if not aggro:
		if not walking_toinit_pos:
			enemy_round(delta)
		else:
			move_and_collide((initial_position - position).normalized() * increase * delta)
			movement(initial_position, "Walk")
			if (position.x <= initial_position.x + 2.5 and position.x >= initial_position.x - 2.5) and (position.y <= initial_position.y + 2.5 and position.y >= initial_position.y - 2.5):
				index_round = 0
				walking_toinit_pos = false
	else:
		if hit:
			knockback(delta)
		else:
			attack()
			if not attacking:
				if move_and_collide((player.position - position).normalized() * increase * delta) == null:
					movement(player.position, "Walk")
			else:
				yield(Utility.pause(0.5), "completed")
		

func attack() -> void:
	if not attacking:
		if randf() < 0.8 :
			if player_in_range:
				attacking = true
				base_attack_animation()
				base_attack()
		elif (player.position.x + 5 > position.x and player.position.x - 5 < position.x) or (player.position.y + 5 > position.y and player.position.y - 5 < position.y):
			if ki_blast_reset:
				if abs(abs(player.position.x - position.x) - abs(player.position.y - position.y)) < 30:
					if player.position.x < position.x:		#CASO SE ALLINEATO IN DIAGONALE
						if player.position.y > position.y:
							ki_blast_direction = 6
							if direction == 2 or direction == 1:
								direction = 0
						else:
							ki_blast_direction = 4
							if direction == 3 or direction == 1:
								direction = 0
					else:
						if player.position.y > position.y:
							ki_blast_direction = 7
							if direction == 2 or direction == 0:
								direction = 1
						else:
							ki_blast_direction = 5
							if direction == 3 or direction == 0:
								direction = 1
				else:
					ki_blast_direction = direction
				attacking = true
				ki_blast_attack()

func ki_blast_animation() -> void:
	play_animation("Ki Blast 1", false)
	
func ki_blast_attack() -> void:
	set_physics_process(false)
	ki_blast_animation()
	ki_blast_reset = false
	var ki_blast: KiBlast = ki_blast_scene.instance()
	if not ki_blast_direction: ki_blast_direction = direction
	ki_blast.position = self.position + ki_blast.init(ki_blast_direction, direction, "EnemyAttack", $Statistics.power)
	AudioManager.play_combact_sound("KiBlast" + str(Utility.random_int(1, 2)) )
	Events.emit_signal("add_entity_attack", ki_blast)
	$KiBlastTimer.start()
	yield(Utility.pause(0.5), "completed")
	attacking = false
	set_physics_process(true)
				
func base_attack_animation() -> void:
	play_animation("Attack 1", false)

func play_animation(name_animation: String, backward: bool = false, speed: int = 0) -> void:
	var direction_animation 
	
	match direction:
		0: direction_animation = "Left"
		1: direction_animation = "Right"
		2: direction_animation = "Up"
		3: direction_animation = "Down"
	
	$AnimatedSprite.play(name_animation + " " + direction_animation, backward)
	
func _on_KiBlastTimer_timeout() -> void:
	ki_blast_reset = true


