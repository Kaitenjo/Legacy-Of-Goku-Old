extends BaseEntity
class_name BaseEnemy

const LAYER: int = 2 #set_collision_mask 0 BASED
var life_bar: EnemyLifeBar
var stats: Dictionary = {} 
var enemy_name: String
var states: Node
var seen_player: bool = false
var initial_position: Vector2 = Vector2()
var increase: int = 0
var player
var navigation: Navigation2D
var hit: bool = false
var just_hit: bool = false
var player_in_range: bool = false
var waiting_for_attack: bool = false
var hit_by_long_attack: bool = false
var long_attack_exited: bool = false
var hit_area: AttackArea
var timerAggro: Timer = Timer.new()
var timer_decision: Timer = Timer.new()
var can_decide: bool = true
var is_boss: bool = false

func _ready():
	add_child(timerAggro)
	add_child(timer_decision)
	timerAggro.connect("timeout", self, "reset_aggro")
	timer_decision.connect("timeout", self, "active_decide")
	if is_boss:
		change_state_machine(1)
		player = get_parent().get_node("Player")
		enable()
		disable()
		yield(Utility.pause(0.5), "completed")
		enable()
	else: states.change_state()
	
func init(name: String, position: Vector2, increase: int, navigation: Navigation2D, path: Array = [], direction: int = 0, exist_left_animation = false, is_boss: bool = false) -> BaseEnemy:
	set_sprite(name)
	load_collisions(name)
	load_specific_states(name)
	self.enemy_name = name
	self.initial_position = position
	self.position = position
	self.increase = increase
	self.exist_left_animation = exist_left_animation
	self.navigation = navigation
	self.is_boss = is_boss
	
	var temp_stats: Dictionary = Info.get_enemy_stats().get(name)
	for key in temp_stats.keys():
		stats[key] = temp_stats[key]
	
	states = $PathManager
	states.init(path, self, direction)
	$CombactManager.init(self)
	
	create_life_bar()
	return self

func create_life_bar() -> void:
	if is_boss: return
	life_bar = load(Paths.ENEMY_LIFE_BAR).instance().init(stats.get("Max Health"), Vector2(-16, 17))
	add_child(life_bar)
	
func set_sprite(name: String) -> void:
	sprite = Utility.load_sprite(name)
	add_child(sprite)

func load_collisions(name: String) -> void:
	var collisions: Dictionary  = Info.get_enemy_collision().get(name)
	for key in collisions.keys():
		 instance_collision(collisions.get(key), key) 

func load_specific_states(name: String) -> void:
	var override_states = Info.get_enemy_states().get(name)
	if !override_states: return
	for state in override_states:
		var name_state = state.get("state")
		match state.get("type"):
			"Animation": 
				get_node(state.get("manager") + "/" + name_state).animations = [state.get("animation")]
			"Script":
				var node = get_node(state.get("manager") + "/" + name_state)
				node.script = load(Paths.ENEMIES_STATES + name + "/" + name_state + ".gd")
				node.animations = [state.get("animation")]
			"State":
				var node = Node.new()
				node.set_name(name_state)
				node.script = load(Paths.ENEMIES_STATES + name + "/" + name_state + ".gd")
				node.animations = [state.get("animation")]
				get_node(state.get("manager")).add_child(node)
	
func instance_collision(collision_info: Dictionary, area: String) -> void:
	var is_shape: bool = collision_info.get("Shape")
	var collision = CollisionShape2D.new() if is_shape else CollisionPolygon2D.new()
	collision.position = collision_info.get("Position")
	collision.disabled = collision_info.has("Disabled")
	
	if is_shape:
		collision.shape = RectangleShape2D.new()
		collision.shape.extents = collision_info.get("Extents") 
	else: collision.polygon = collision_info.get("Polygon")

	if "Collision" in area:
		collision.set_name(area)
		self.add_child(collision)
	else: get_node(area).add_child(collision)
	
func _physics_process(delta: float) -> void:
	states.physics_process(delta)

func disable():
	set_physics_process(false)

func enable():
	set_physics_process(true)

func change_state_machine(state: int = 0):
	states = $PathManager if states == $CombactManager else $CombactManager
	states.change_state(state)
	if states == $CombactManager:
		aggro_left()
 
func take_decision() -> int:
	if not can_decide: return 0
	var state = 0
	
	match states.current_key:
		1:
			if just_hit:
				just_hit = false
				states.get_node("Walk").set_target("Player")
				state = 2
			elif player_in_range:
				if not waiting_for_attack:
					can_decide = false
					waiting_for_attack = true
					var time = Utility.random_int(0, 1)
					timer_decision.wait_time = time
					timer_decision.start()
				else:
					waiting_for_attack = false
					state = 3
			else:
				var rand = Utility.random_int(1, 100)
				if rand <= 65:
					states.get_node("Walk").set_target("Player")
					state = 2
				else:
					state = 1
					
			return state
		2:
			if player_in_range:
				state =  3 if Utility.random_int(1, 100) <= 65 else 1
#			else:
#				var rand = Utility.random_int(1, 100)
#				if rand <= 20:
#					state = 1
#				else:
#					state = 2
#					states.get_node("Walk").set_target("Player")
				
			return state
			can_decide = true

	return 0

func active_decide():
	can_decide = true
	
func set_direction(new_direction: int) -> void:
	direction = new_direction
	for node in [$Sight, $Check, $BaseAttack]:
		node.rotation_degrees = Direction.get_degrees(new_direction)
	enable_horizontal_collision() if direction in [0, 1] else enable_vertical_collision()
	play_animation(states.current_state.animations, false)

func enable_vertical_collision() -> void:
	$VerticalCollision.call_deferred("set", "disabled", false)
	$HorizontalCollision.call_deferred("set", "disabled", true)
	$HorizontalHitBox.get_child(0).call_deferred("set", "disabled", true)
	$VerticalHitBox.get_child(0).call_deferred("set", "disabled", false)
	
func enable_horizontal_collision() -> void:
	$VerticalCollision.call_deferred("set", "disabled", true)
	$HorizontalCollision.call_deferred("set", "disabled", false)
	$HorizontalHitBox.get_child(0).call_deferred("set", "disabled", false)
	$VerticalHitBox.get_child(0).call_deferred("set", "disabled", true)

func disable_hitboxes() -> void:
	$VerticalHitBox.get_child(0).call_deferred("set", "disabled", true)
	$HorizontalHitBox.get_child(0).call_deferred("set", "disabled", true)

func enable_base_attack() -> void:
	$BaseAttack.set_rotate(direction)
	$BaseAttack.init(self, LAYER, direction, stats.get("Attack"), 35, 0.5, 0)
	$BaseAttack.enable()
	
func disable_base_attack() -> void:
	$BaseAttack.disable()

func wait(time: float) -> bool:
	var timer = StateTimer.new()
	states.connect("state_changed", timer, "state_changed")
	return yield(timer.wait(time), "completed")
	
#ANIMATIONS REGION
func set_frame_animation(frame: int) -> void:
	sprite.frame = frame

func stop_animation() -> void:
	sprite.stop()

func set_damage() -> void:
	if not is_boss: life_bar.show()
	var damage: int = ceil(2 * pow(hit_area.damage, 2) / (hit_area.damage + stats.get("Endurance"))) + ceil(Utility.nextGaussian3(5, 2.7386127875258, 1, 9))
	update_health(damage)
	Events.emit_signal("show_damage_label", self.position, damage)

func set_long_damage() -> void:
	if not is_boss: life_bar.show()
	Utility.pause(0)
	hit_by_long_attack = true
	long_attack_exited = false
	var base_damage: int = ceil(2 * pow(hit_area.damage, 2) / (hit_area.damage + + stats.get("Endurance")))
	
	while hit_by_long_attack:
		var damage:int = base_damage + ceil(Utility.nextGaussian3(5, 2.7386127875258, 1, 9))
		update_health(damage)
		Events.emit_signal("show_damage_label", self.position, damage)
		yield(Utility.pause(hit_area.tick_damage), "completed")

func update_health(val: int) -> void:
	stats['Actual Health'] -= (val if stats['Actual Health'] - val >= 0 else stats['Actual Health'])
	Events.emit_signal("update_boss_bar_health", stats.get('Actual Health')) if is_boss else life_bar.update_health(stats.get("Actual Health"))
	
func die() -> void: 
	yield(death_boss(), "completed") if is_boss else death_enemy()
	queue_free()

func death_enemy() -> void:
	disable()
	Events.emit_signal("show_explosion", position)
	Events.emit_signal("send_experience_to_player", stats.get("Experience"))
	
func death_boss() -> void:
	Events.emit_signal("disable_entities")
	Events.emit_signal("disable_gui")
	death_boss_explosions()
	death_boss_animation()
	death_boss_sound()
	yield(Utility.pause(5.5), "completed")
	visible = false
	Events.emit_signal("send_experience_to_player", stats.get("Experience"))
	Events.emit_signal("hide_boss_bar")
	yield(Events, "ended_update_experience")
	Events.emit_signal("boss_defeated")
	queue_free()

func death_boss_explosions() -> void:
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	for i in range(55):
		yield(Utility.pause(0.1), "completed")
		random.randomize()
		Events.emit_signal("show_explosion", global_position + Vector2(random.randf_range(-30, 30), random.randf_range(-30, 30)))

func death_boss_animation() -> void:
	for i in range (11):
		play_animation(["Hit"], false)
		$Sprite.frame = 0
		yield($Sprite, "animation_finished")
		yield(Utility.pause(0.5), "completed")

func death_boss_sound() -> void:
	AudioManager.play_combact_sound("Explosion1")
	yield(Utility.pause(1), "completed")
	AudioManager.play_combact_sound("Death1")
	yield(Utility.pause(0.75), "completed")
	AudioManager.play_combact_sound("Explosion1")
	yield(Utility.pause(1), "completed")
	AudioManager.play_combact_sound("Death1")
	yield(Utility.pause(0.75), "completed")
	AudioManager.play_combact_sound("Explosion1")
	yield(Utility.pause(1), "completed")
	AudioManager.play_combact_sound("Death1")
	AudioManager.play_combact_sound("Explosion2")
	yield(Utility.pause(1), "completed")
	AudioManager.play_combact_sound("Explosion1")

func map_entity_scouter() -> EntityScouter.MappedEntity:
	return EntityScouter.MappedEntity.new(enemy_name, get_global_transform_with_canvas().origin, "Enemy", stats, sprite.animation, sprite.flip_h)
	
func _on_BaseAttack_area_entered(area: Area2D) -> void:
	on_BaseAttack_area_entered(area)

func on_BaseAttack_area_entered(area: Area2D) -> void:
	pass
	
func _on_HitBox_area_entered(area: AttackArea):
	var new_area = Area2D.new()
	new_area.script = load(Paths.ATTACK_AREA_SCRIPT)
	var data = area.clone()
	increase_knockback(data)
	new_area.init(data.get("Caster"), LAYER, data.get("Direction"), data.get("Damage"), data.get("Knockback"), data.get("Time Knockback"), data.get("Tick Damage"), data.get("Type"))
	area.connect("update_knockback", new_area, "update_knockback")
	hit_area = new_area
	hit = true
	just_hit = true
	aggro_left()

func increase_knockback(data: Dictionary) -> void:
	if is_boss and data.get("Type") == "Ray": data["Knockback"] = data.get("Knockback") * 2.5
	
func _on_HitBox_area_exited(area):
	if hit_area.type == "Ray": 
		hit_by_long_attack = false
		long_attack_exited = true
	
func _on_Sight_area_entered(area):
	player = area.get_parent()
	seen_player = true
	aggro_left()

func _on_Sight_area_exited(area):
	seen_player = false
	
func _on_Check_area_entered(area):
	player_in_range = true

func _on_Check_area_exited(area):
	player_in_range = false

func aggro_left() -> void:
	if is_boss: return
	timerAggro.stop()
	timerAggro.wait_time = Utility.random_int(5, 15)
	timerAggro.start()

#value 3 of PathState = Back. Didn't use the explicit value cause cicle-dependency error
func reset_aggro() -> void:
	change_state_machine(3) if not hit and not seen_player else aggro_left() 
		
class PathMovement:
	
	var vector: Vector2
	var direction: int
	var time: float
	var increase: int

	func _init(direction: int, vector: Vector2 = Vector2.ZERO, increase: int = 0, time: float = 0) -> void:
		self.vector = vector
		self.direction = direction
		self.increase = increase
		self.time = time
