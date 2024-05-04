extends BaseEntity
class_name BaseEnemy

const LAYER: int = 2 #set_collision_mask 0 BASED
var life_bar: SmallLifeBar
var stats: EnemyStats
var enemy_name: String
var seen_player: bool = false
var initial_position: Vector2 = Vector2()
var increase: int = 0
var player
var navigation: Navigation2D
var hit: bool = false
var just_hit: bool = false
var is_in_base_attack_range: bool = false
var waiting_for_attack: bool = false
var hit_by_continuous_attack: bool = false
var hit_area: AttackArea
var timer_aggro: Timer = Timer.new()
var timer_decision: Timer = Timer.new()
var can_decide: bool = true
var is_boss: bool = false
var boss_initial_direction: int = Direction.Directions.NONE
var areas: Array

func _ready():
	for timer in [state_timer, timer_aggro, timer_decision]:
		add_child(timer)
	areas = [$Sight, $Check, $BaseAttack]
	machine_state.connect("state_changed", state_timer, "state_changed")
	timer_aggro.connect("timeout", self, "reset_aggro")
	timer_decision.connect("timeout", self, "active_decide")
	if is_boss:
		Events.connect("ask_boss_health", self, "get_boss_health")
		player = get_parent().get_node("Player")
		change_state_machine(1)
		self.direction = boss_initial_direction
		disable()
		yield(Utility.pause(0.5), "completed")
		enable()
	else: machine_state.start()
	
func init(name: String, position: Vector2, increase: int, navigation: Navigation2D, path: Array = [], exists_left_animation = false, is_boss: bool = false, boss_initial_direction: int = Direction.Directions.NONE, random_walk: bool = false) -> BaseEnemy:
	set_sprite(name)
	load_collisions(name)
	
	self.enemy_name = name
	self.initial_position = position
	self.position = position
	self.increase = increase
	self.exists_left_animation = exists_left_animation
	self.navigation = navigation
	self.is_boss = is_boss
	
	if is_boss:
		self.boss_initial_direction = boss_initial_direction;
		
	set_stats()
	
	machine_state = $PathManager
	machine_state.init(path, self, name, random_walk)
	$CombactManager.init(self, name)
	
	set_life_bar()
	return self

#ABSTRACT
func set_stats() -> void:
	pass
	
func set_sprite(name: String) -> void:
	sprite = Utility.load_sprite(name)
	add_child(sprite)

func load_collisions(name: String) -> void:
	var collisions: Dictionary = get_collisions()
	for key in collisions.keys():
		 instance_collision(collisions.get(key), key) 

func get_collisions() -> Dictionary:
	return {}

func get_states(name: String, manager: int):
	return null

func instance_collision(collision: EnemyCollision, area: String) -> void:
	var is_shape: bool = collision.type == CollisionType.Shape
	var new_collision = CollisionShape2D.new() if is_shape else CollisionPolygon2D.new()
	new_collision.position = collision.position
	new_collision.disabled = collision.disabled
	
	if is_shape:
		new_collision.shape = RectangleShape2D.new()
		new_collision.shape.extents = collision.extents
	else: new_collision.polygon = collision.edges

	if "Body" in area:
		new_collision.set_name(area)
		self.add_child(new_collision)
	else: 
		var custom = collision.area.type != CustomAreaType.None
		var node: Area2D = create_custom_area(collision.area, area) if custom else get_node(area)
		new_collision.set_name("Collision")
		node.add_child(new_collision)

func create_custom_area(area: CustomArea, name_area: String) -> Area2D:
	var node = AttackArea.new()
	node.set_collision_layer_bit(0, false)
	node.set_collision_mask_bit(0, false)
	node.set_name(name_area)
	match area.type:
		CustomAreaType.Check:
			node.set_collision_mask_bit(3, true)
		CustomAreaType.Custom:
			match area.interaction_type:
				InteractionType.Layer:
					for bit in area.bits:
						node.set_collision_layer_bit(bit, true)
				InteractionType.Mask:
					for bit in area.bits:
						node.set_collision_mask_bit(bit, true)
	self.add_child(node)
	return node

func set_life_bar() -> void:
	if is_boss: return
	life_bar = load(Paths.SMALL_BAR).instance().init(stats.max_health, Vector2(-16, 17))
	add_child(life_bar)
	
func disable():
	set_physics_process(false)
	state_timer.pause()
	sprite.playing = false
	for timer in [timer_aggro, timer_decision]:
		timer.paused = true

func enable():
	set_physics_process(true)
	state_timer.resume()
	sprite.playing = true
	for timer in [timer_aggro, timer_decision]:
		timer.paused = false

func change_state_machine(state: int = 0):
	machine_state = $PathManager if machine_state == $CombactManager else $CombactManager
	machine_state.change_state(state)
	if machine_state == $CombactManager:
		aggro_left()
 
func take_decision() -> int:
	if not can_decide: return 0
	
	match machine_state.current_key:
		1: return idle()
		2: return walk()

	return 0

func idle() -> int:
	if just_hit:
		just_hit = false
		machine_state.get_node("Walk").set_target("Player")
		return 2
	
	if is_in_base_attack_range:
		if not waiting_for_attack:
			can_decide = false
			waiting_for_attack = true
			var time = Utility.random_int(0, 1) + 0.01
			timer_decision.wait_time = time
			timer_decision.start()
			return 0
		else:
			waiting_for_attack = false
			return 3

	var rand = Utility.random_int(1, 100)
	if rand <= 65:
		machine_state.get_node("Walk").set_target("Player")
		return 2
	else:
		return 1
			
	return 0

func exit_idle() -> void:
	waiting_for_attack = false

func walk() -> int:
	if is_in_base_attack_range:
		return 3 if Utility.random_int(1, 100) <= 65 else 1
	return 0

func wait_after_decision(start: int, end: int, increase: float):
	can_decide = false
	timer_decision.wait_time = rand_range(start, end) + increase
	timer_decision.start()

func active_decide():
	can_decide = true
	
func set_direction(new_direction: int) -> void:
	direction = new_direction
	for node in areas:
		node.rotation_degrees = Direction.get_degrees(new_direction)
	enable_collisions()
	play_animation(machine_state.current_state.animation, false)

func enable_collisions() -> void:
	enable_horizontal_collision() if Direction.is_horizontal(direction) else enable_vertical_collision()
	
func disable_collisions() -> void:
	$VerticalHitBox.get_child(0).call_deferred("set", "disabled", true)
	$HorizontalHitBox.get_child(0).call_deferred("set", "disabled", true)
	
func enable_vertical_collision() -> void:
	change_state_collisions()
	
func enable_horizontal_collision() -> void:
	change_state_collisions(false)

func change_state_collisions(vertical: bool = true) -> void:
	$VerticalBody.call_deferred("set", "disabled", !vertical)
	$HorizontalBody.call_deferred("set", "disabled", vertical)
	$HorizontalHitBox.get_child(0).call_deferred("set", "disabled", vertical)
	$VerticalHitBox.get_child(0).call_deferred("set", "disabled", !vertical)

func enable_base_attack() -> void:
	$BaseAttack.set_rotate(direction)
	$BaseAttack.init(self, LAYER, direction, stats.attack, 35, 0.5, 0, AttackArea.Type.BaseAttack)
	$BaseAttack.enable()
	
func disable_base_attack() -> void:
	$BaseAttack.disable()
	
#ANIMATIONS REGION
func set_frame_animation(frame: int) -> void:
	sprite.frame = frame

func stop_animation() -> void:
	sprite.stop()

func get_boss_health() -> void:
	yield(Utility.pause(0), "completed")
	Events.emit_signal("response_boss_health", stats.max_health)
	
func set_damage() -> void:
	if not is_boss: life_bar.show()
	var damage: int = ceil(2 * pow(hit_area.damage, 2) / (hit_area.damage + stats.endurance)) + ceil(Utility.nextGaussian3(5, 2.7386127875258, 1, 9))
	update_health(damage)
	Events.emit_signal("show_damage_label", self.position, damage)

func set_long_damage() -> void:
	if not is_boss: life_bar.show()
	Utility.pause(0)
	hit_by_continuous_attack = true
	var base_damage: int = ceil(2 * pow(hit_area.damage, 2) / (hit_area.damage + + stats.endurance))
	
	while hit_by_continuous_attack:
		var damage:int = base_damage + ceil(Utility.nextGaussian3(5, 2.7386127875258, 1, 9))
		update_health(damage)
		Events.emit_signal("show_damage_label", self.position, damage)
		yield(Utility.pause(hit_area.tick_damage), "completed")

func update_health(val: int) -> void:
	stats.health -= (val if stats.health - val >= 0 else stats.health)
	Events.emit_signal("update_boss_bar_health", stats.health) if is_boss else life_bar.update_value(stats.health)
	
func die() -> void: 
	yield(death_boss(), "completed") if is_boss else death_enemy()
	queue_free()

func death_enemy() -> void:
	disable()
	Events.emit_signal("enemy_defeated", self)
	Events.emit_signal("show_explosion", position)
	Events.emit_signal("send_experience_to_player", stats.experience)
	
func death_boss() -> void:
	Events.emit_signal("disable_entities")
	Events.emit_signal("disable_gui")
	death_boss_explosions()
	death_boss_animation()
	death_boss_sound()
	yield(Utility.pause(6), "completed")
	visible = false
	Events.emit_signal("hide_boss_bar")
	Events.emit_signal("enemy_defeated", self)
	Events.emit_signal("send_experience_to_player", stats.experience)
	yield(Events, "update_experience_completed")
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
		play_animation("Hit", false)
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

func map_entity_scouter() -> BaseEntity.ScouterData:
	return ScouterData.new(enemy_name, get_global_transform_with_canvas().origin, "Enemy", ComputerInfo.ScouterStats.new(stats.health, stats.attack, 0, stats.endurance), sprite.animation, sprite.frame, sprite.flip_h)
	
func _on_BaseAttack_area_entered(area: Area2D) -> void:
	on_BaseAttack_area_entered(area)

func on_BaseAttack_area_entered(area: Area2D) -> void:
	pass
	
func _on_HitBox_area_entered(area: AttackArea):
	var new_area = AttackArea.new()
	new_area.script = load(Paths.ATTACK_AREA_SCRIPT)
	var data: AttackArea.AreaData = area.clone()
	increase_knockback(data)
	new_area.init(data.caster, LAYER, data.direction, data.damage, data.knockback, data.time_knockback, data.tick_damage, data.type)
	area.connect("update_knockback", new_area, "update_knockback")
	hit_area = new_area
	hit = true
	just_hit = true
	aggro_left()

func increase_knockback(data: AttackArea.AreaData) -> void:
	if is_boss:
		match data.type:
			AttackArea.Type.BaseAttack: data.knockback *= 2.5
			AttackArea.Type.Ability: data.knockback *= 2
	
func _on_HitBox_area_exited(area: AttackArea):
	if hit_area.type == AttackArea.Type.RayAbility: 
		hit_by_continuous_attack = false 
	
func _on_Sight_area_entered(area: Area2D):
	player = area.get_parent()
	seen_player = true
	aggro_left()

func _on_Sight_area_exited(area: Area2D):
	seen_player = false
	
func _on_Check_area_entered(area: Area2D):
	is_in_base_attack_range = true

func _on_Check_area_exited(area: Area2D):
	is_in_base_attack_range = false

func is_aggro() -> bool:
	return machine_state == $CombactManager

func bounds_exited(body: BaseEnemy):
	if body == self and machine_state == $PathManager:
		machine_state.bounds_exited()
		
func aggro_left() -> void:
	if is_boss: return
	timer_aggro.stop()
	timer_aggro.wait_time = Utility.random_int(5, 15)
	timer_aggro.start()

#value 3 of PathState = Back. Didn't use the explicit value cause cicle-dependency error
func reset_aggro() -> void:
	change_state_machine(3) if not hit and not seen_player else aggro_left() 
		
class EnemyStats:
	var health: int 
	var max_health: int 
	var attack: int
	var knockback: int
	var time_knockback: float 
	var experience: int 
	var endurance: int

	func _init(health: int, attack: int, knockback: int, time_knockback: float, experience: int, endurance: int):
		self.health = health
		self.max_health = health
		self.attack = attack
		self.knockback = knockback
		self.time_knockback = time_knockback
		self.experience = experience
		self.endurance = endurance

enum CollisionType {
	Shape,
	Polygon
}

enum CustomAreaType {
	None,
	Check,
	HitBox,
	Custom
}

enum InteractionType {
	Layer
	Mask
}

class EnemyCollision:
	var type: int
	var position: Vector2
	var disabled: bool
	var area: CustomArea

	func _init(type: int, position: Vector2, disabled: bool, custom_type: int = 0, interaction: int = 0, bits: Array = []):
		self.type = type
		self.position = position
		self.disabled = disabled
		self.area = CustomArea.new(custom_type, interaction, bits)

class CustomArea:
	var type: int
	var interaction_type: int
	var bits: Array

	func _init(type: int, interaction_type: int, bits: Array):
		self.type = type
		self.interaction_type = interaction_type
		self.bits = bits

class ShapeCollision extends EnemyCollision:
	var extents: Vector2

	func _init(position: Vector2, extents: Vector2, disabled: bool = false, custom_type: int = 0, interaction: int = 0, bits: Array = []).(CollisionType.Shape, position, disabled, custom_type, interaction, bits):
		self.extents = extents

class PolygonCollision extends EnemyCollision:
	var edges: Array

	func _init(position: Vector2, edges: Array, disabled: bool = false, custom_type: int = 0, interaction: int = 0, bits: Array = []).(CollisionType.Polygon, position, disabled, custom_type, interaction, bits):
		self.edges = edges


enum Manager {
	Path,
	Combact
}

enum Type {
	Animation,
	Script,
	State
}

class EnemyState:
	var type: int
	var manager: int
	var state: int
	var animation: String
	var new_script: String
	
	func _init(type: int, manager: int, state: int, animation: String, new_script: String = ''):
		self.type = type
		self.manager = manager
		self.state = state
		self.animation = animation
		self.new_script = new_script
