extends BaseEntity
class_name Player

const LAYER: int = 4 #set_collision_mask 0 BASED
var stats: Dictionary = {}
var hit_wall_positions: Dictionary = {
	Direction.Directions.LEFT: Vector2(-3, 14.5),
	Direction.Directions.RIGHT: Vector2(3, 14.5),
	Direction.Directions.UP: Vector2(0, 13),
	Direction.Directions.DOWN: Vector2(0, 16)
}
var long_attack_running: bool = false
var is_rigenerating: bool = false
var state_unchanged: bool = true
var direction8: int 
var hit: bool = false
var hit_area: AttackArea
var states: Node
var sprite_name: String
var character_name: String
var actions: Array = [
	CharacterStates.Action.new("base_attack", PlayerBaseState.State.BaseAttack),
	CharacterStates.Action.new("ghost_attack", PlayerBaseState.State.FastAttack, 10),
	CharacterStates.Action.new("ki_blast", PlayerBaseState.State.KiBlast, 2),
	CharacterStates.Action.new("teleport", PlayerBaseState.State.Teleport, 20)
	]

#HANDLER REGION
func _ready() -> void:
	set_zoom_camera()
	Events.connect("update_zoom_camera", self, "set_zoom_camera")
	Events.connect("hit", self, "hit")
	Events.connect("level_up_animation", self, "level_up_animation")
	Events.connect("get_item", self, "get_item")
	Events.connect("send_experience_to_player", self, "update_experience")
	Events.connect("use_item", self, "use_item")
	Events.connect("grab_health_drop", self, "grab_health_drop")
	Events.connect("grab_energy_drop", self ,"grab_energy_drop")
	energy_regeneration()

func load_character(character_name: String, character_data: Dictionary):
	self.character_name = character_name
	sprite_name = character_data.get("Sprite")
	stats = character_data.get("Statistics")
		
	var character_states: Array = CharacterStates.get_character_states(character_name)
	$StateManager.load_character_states(self, character_name, character_states)
	
	actions.resize(4)
	for node in character_states:
		actions.append(node.action)
	
	sprite = Utility.load_sprite(character_name + "/" + sprite_name)
	play_animation(["Stand"])
	add_child(sprite)
	
func init():
	states = $StateManager
	states.init(self)
	
func reset():
	sprite.queue_free()
	
func _input(event: InputEvent) -> void:
	states.input(event)

func _physics_process(delta: float) -> void:
	states.physics_process(delta)

func disable():
	set_process_input(false)
	set_physics_process(false)
	states.change_state(PlayerBaseState.State.Idle)
	states.emit_signal("state_changed")  #To prevent the afk animation play

func enable():
	set_process_input(true)
	set_physics_process(true)

func enable_change_map(direction: int) -> void:
	set_collision_layer_bit(0, false)
	set_collision_mask_bit(1, false)
	states.states[PlayerBaseState.State.ChangeMap].set_direction(direction)
	states.change_state(PlayerBaseState.State.ChangeMap)
	set_physics_process(true)

func end_change_map() -> void:
	states.states[PlayerBaseState.State.ChangeMap].ended()
	set_physics_process(false)
	set_collision_layer_bit(0, true)
	set_collision_mask_bit(1, true)

#Specific method for state base attack
func play_attack_animation(animations: Array, backward: bool = false) -> void:
	sprite.flip_h = not exist_left_animation and direction == Direction.Directions.LEFT
	var end_value  = animations.size() - 1 
	if direction in [Direction.Directions.DOWN, Direction.Directions.UP]:
		end_value = 1
		sprite.flip_h = Utility.random_int(0, 1)
	var animation =  animations[0] if animations.size() == 1 else animations[Utility.random_int(0, end_value)] + " " + Direction.get_direction_animation(direction, exist_left_animation)
	sprite.play(animation, backward)
	
#PROPERTY REGION
func set_direction(new_direction: int) -> void:
	direction = new_direction
	set_hitwall()
	play_animation(states.current_state.animations)
	$BaseAttack.set_rotate(direction)
	
func set_hitwall() -> void:
	$HitWall.position = hit_wall_positions.get(direction)
	
func enable_hit_wall() -> void:
	$HitWall/CollisionShape.call_deferred("set", "disabled", false)
	
func disable_hit_wall() -> void:
	$HitWall/CollisionShape.call_deferred("set", "disabled", true)

func enable_base_attack() -> void:
	$BaseAttack.init(self, LAYER, direction, stats.get("Attack"), 35, 0.5, 0)
	$BaseAttack.enable()
	
func disable_base_attack() -> void:
	$BaseAttack.disable()

func set_zoom_camera() -> void:
	$Camera.zoom = Settings.zoom_camera

func enable_smoothing() -> void:
	$Camera.smoothing_enabled = true
	
func disable_smoothing() -> void:
	$Camera.smoothing_enabled = false

func start_shake() -> void:
	Utility.shake($Camera, "position", $Camera.position, 0.49, -15, 15)

func stop_shake() -> void:
	Utility.interrupt_shake()
	$Camera.position = Vector2()

func save() -> Dictionary:
	return stats
		
func wait(time: float) -> bool:
	var timer = StateTimer.new()
	states.connect("state_changed", timer, "state_changed")
	return yield(timer.wait(time), "completed")

#STATS REGION
func energy_regeneration():
	if is_rigenerating:
		return
		
	is_rigenerating = true
	var recharge_energy: int = ceil(stats.get("Max Energy")/20)
	
	while stats.get("Actual Energy") + recharge_energy <= stats.get("Max Energy"):
		yield(Utility.pause(5), "completed")
		stats["Actual Energy"] += recharge_energy
		Events.emit_signal("update_energy", stats.get("Actual Energy"))
		
	stats["Actual Energy"] = stats["Max Energy"]
	Events.emit_signal("update_energy", stats.get("Actual Energy"))
	is_rigenerating = false
	
func set_damage(area: AttackArea) -> void:
	var damage: int = ceil(2 * pow(area.damage, 2) / (area.damage + stats.get("Endurance"))) + ceil(Utility.nextGaussian3(5, 2.7386127875258, 1, 9))
	damage = 1 if damage < 1 else damage
	
	if stats.get("Actual Health") - damage > 0:
		stats["Actual Health"] -= damage
		Events.emit_signal("show_damage_label", self.position, damage)
	else:
		stats["Actual Health"] = 0
			
	Events.emit_signal("update_health", stats["Actual Health"])

func base_use_energy(val: int) -> void:
	use_energy(val)
	energy_regeneration()
	
func ray_use_energy(val: int) -> void:
	use_energy(val)
	
func use_energy(val: int) -> void:
	stats["Actual Energy"] = stats.get("Actual Energy") - val if stats.get("Actual Energy") - val >= 0 else 0
	Events.emit_signal("update_energy", stats.get("Actual Energy"))
	
func long_attack_use_energy() -> void:
	long_attack_running = true
	usage_long_energy()
	
	yield(Events, "stop_use_energy")
	long_attack_running = false
	
func usage_long_energy() -> void:
	yield(Utility.pause(0), "completed") #HANDLE ASYNCRONYSM
	while long_attack_running:
		ray_use_energy(0)
		if not stats.get("Actual Energy"):
			Events.emit_signal("stop_long_attack")
		yield(Utility.pause(0.05), "completed")
		
	energy_regeneration()
	
func use_item(bonus_stats: Dictionary) -> void:
	for string in ["Health", "Energy"]:
		if not bonus_stats.has("Actual " + string):
			bonus_stats["Actual " + string] = 0
		
		update_life_or_energy("Actual " + string, stats.get("Max " + string), bonus_stats.get("Actual " + string), "update_" + string.to_lower())
		bonus_stats.erase("Actual " + string)

	for key in bonus_stats.keys():
		stats[key] += bonus_stats[key]
			
func grab_health_drop(percentage: int) -> void:
	update_life_or_energy("Actual Health", stats.get("Max Health"), percentage, "update_health", true)
	
func grab_energy_drop(percentage: int) -> void:
	update_life_or_energy("Actual Energy", stats.get("Max Energy"), percentage, "update_energy", true)

func update_life_or_energy(actual_stat: String, max_stat: int, new_value: int, name_signal: String, drop: bool = false) -> void:
	stats[actual_stat] += ceil(max_stat / 100.0 * new_value) if drop else new_value
	if stats.get(actual_stat) > max_stat:
		stats[actual_stat] = max_stat
	Events.emit_signal(name_signal, stats.get(actual_stat))
	
func check_enough_energy(val: float) -> bool:
	return true if stats["Actual Energy"] >= val else AudioManager.play_interface_sound("ActionNotAllowed")

func update_experience(val: int) -> void:
	if stats["Actual Exp"] + val < stats["Exp Next Level"]:
		stats["Actual Exp"] += val
		Events.emit_signal("update_experience", val)
		yield(Utility.pause(0), "completed")
		Events.emit_signal("ended_update_experience")
	else:
		level_up(val)

func level_up(val: int) -> void:
	var increase_attack: int = 0
	var increase_power: int = 0
	var increase_endurance: int = 0
	var increase_health: int = 0
	var increase_energy: int = 0
	var new_val = val
	
	while new_val >= stats["Exp Next Level"] - stats["Actual Exp"]:
		new_val -= (stats["Exp Next Level"] - stats["Actual Exp"])
		
		increase_attack += Utility.random_int(0, 3)
		increase_power += Utility.random_int(0, 3)
		increase_endurance += Utility.random_int(0, 3)
		increase_health += Utility.random_int(1, 5) + ceil(stats["Max Health"]/20)
		increase_energy += Utility.random_int(1, 5) + ceil(stats["Max Energy"]/20)
		
		stats["Actual Exp"] = 0
		stats["Level"] += 1
		stats["Exp Next Level"] += 100

	stats["Attack"] += increase_attack
	stats["Power"] += increase_power
	stats["Endurance"] += increase_endurance
	stats["Max Health"] += increase_health
	stats["Max Energy"] += increase_energy
	stats["Actual Exp"] += new_val
	
	stats["Actual Health"] = stats["Max Health"]
	stats["Actual Energy"] = stats["Max Energy"]
	
	var in_queue: Array = []
	Events.emit_signal("check_open_level_up", in_queue)
	if in_queue[0]:
		yield(Events, "start_level_up")
	
	Events.emit_signal("open_interface", "LevelUp", [stats["Level"], stats["Actual Exp"], 
	stats["Exp Next Level"],stats["Attack"], increase_attack, stats["Power"], increase_power,
	stats["Endurance"], increase_endurance, stats["Max Health"], increase_health, 
	stats["Max Energy"], increase_energy])
	
	sprite.flip_h = false
	sprite.play("Level Up")
	yield(sprite, "animation_finished")
	play_animation(["Stand"])

func map_entity_scouter() -> EntityScouter.MappedEntity:
	return EntityScouter.MappedEntity.new(character_name + "/" + sprite_name, get_global_transform_with_canvas().origin, "Player", stats, sprite.animation, sprite.flip_h)
	
func _on_VerticalHitBox_area_entered(area):
	if not hit:
		set_damage(area)
		hit = true
		hit_area = area

func _on_Sight_body_entered(body):
	Events.emit_signal("entity_in_scouter_range", body)

func _on_Sight_body_exited(body):
	Events.emit_signal("entity_out_scouter_range", body)
	
func get_item():
	sprite.flip_h = false
	sprite.play("Grab")
