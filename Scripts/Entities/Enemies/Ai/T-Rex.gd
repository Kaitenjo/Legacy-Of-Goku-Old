extends BaseEnemy

var charge_range: bool = false
var player_hit_by_charge: bool = false
var hit_column: bool = false

func _ready():
	$CheckCharge.connect("area_entered", self, "_on_CheckCharge_area_entered")
	$CheckCharge.connect("area_exited", self, "_on_CheckCharge_area_exited")
	$ChargeHitBox.connect("area_entered", self, "_on_ChargeHitBox_area_entered")
	$ChargePhysicHitBox.connect("body_entered", self, "_on_ChargePhysicHitBox_body_entered")
	areas.append_array([$CheckCharge, $ChargePhysicHitBox])
	self.direction = boss_initial_direction

func set_stats() -> void:
	stats = BaseEnemy.EnemyStats.new(250, 250, 5, 30, 0.8, 200, 10)

func get_collisions() -> Dictionary:
	return {
		"Sight": BaseEnemy.ShapeCollision.new(Vector2(0, 28), Vector2(23.5, 28.5)),
		"Check": BaseEnemy.ShapeCollision.new(Vector2(-20, 5), Vector2(5, 20)),
		"BaseAttack": BaseEnemy.ShapeCollision.new(Vector2(-20, 5), Vector2(5, 20), true),
		"HorizontalHitBox": BaseEnemy.ShapeCollision.new(Vector2(), Vector2(29, 29)),
		"VerticalHitBox": BaseEnemy.ShapeCollision.new(Vector2(-0.5, 0.5), Vector2(30.5, 29.5)),
		"HorizontalBody": BaseEnemy.ShapeCollision.new(Vector2(0, 13), Vector2(20, 6)),
		"VerticalBody": BaseEnemy.ShapeCollision.new(Vector2(0.5, 13), Vector2(27, 5)),
		"CheckCharge": BaseEnemy.ShapeCollision.new(Vector2(-60, -10), Vector2(60, 60), false, BaseEnemy.CustomAreaType.Check),
		"ChargePhysicHitBox": BaseEnemy.ShapeCollision.new(Vector2(-20, 5), Vector2(6, 14), false, BaseEnemy.CustomAreaType.Custom, BaseEnemy.InteractionType.Layer, [8]),
		"ChargeHitBox": BaseEnemy.ShapeCollision.new(Vector2(0.5, 13), Vector2(30, 30), true, BaseEnemy.CustomAreaType.HitBox),
	}

func get_states(name: String, manager: int) -> Array:
	var states: Dictionary = {
		Manager.Combact: [
			EnemyState.new(Type.State, Manager.Combact, CombactState.State.Charge, "Charge", "Charge"),
			EnemyState.new(Type.State, Manager.Combact, CombactState.State.Stunned, "Hit", "Stunned")
		]
	}
	return states.get(manager)

func enable_charge_attack() -> void:
	$ChargeHitBox/Collision.call_deferred("set", "disabled", false)
	$ChargeHitBox.init(self, LAYER, direction, stats.attack, 35, 0.5, 0, AttackArea.Type.Ability)
	$ChargePhysicHitBox/Collision.call_deferred("set", "disabled", false)
	
func disable_charge_attack() -> void:
	$ChargeHitBox/Collision.call_deferred("set", "disabled", true)
	$ChargePhysicHitBox/Collision.call_deferred("set", "disabled", true)

func _on_CheckCharge_area_entered(area: Area2D) -> void:
	charge_range = true
		
func _on_CheckCharge_area_exited(area: Area2D) -> void:
	charge_range = false

func _on_ChargeHitBox_area_entered(area: Area2D) -> void:
	player_hit_by_charge = true
	state_timer.state_changed()

func _on_ChargePhysicHitBox_body_entered(body: KinematicBody2D) -> void:
	hit_column = true

func idle() -> int:
	if just_hit:
		just_hit = false
		machine_state.get_node("Walk").set_target("Player")
		return 2
	
	if is_in_base_attack_range:
		if not waiting_for_attack:
			can_decide = false
			waiting_for_attack = true
			var time = Utility.random_int(0, 1)
			timer_decision.wait_time = time
			timer_decision.start()
			return 0
		else:
			waiting_for_attack = false
			return 3
	elif charge_range:
		if not waiting_for_attack:
			can_decide = false
			waiting_for_attack = true
			var time = Utility.random_int(0, 1)
			timer_decision.wait_time = time
			timer_decision.start()
			return 0
		else:
			waiting_for_attack = false
			return 8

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
	elif charge_range:
		return 8 if Utility.random_int(1, 100) <= 65 else 1
	return 0
