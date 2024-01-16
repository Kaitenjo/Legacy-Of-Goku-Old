extends EnemyStateManager

func init(enemy: BaseEnemy, name: String) -> void:
	states = {
		CombactState.State.Idle: $Idle,
		CombactState.State.Walk: $Walk,
		CombactState.State.BaseAttack: $BaseAttack,
		CombactState.State.Hit: $Hit,
		CombactState.State.HitRay: $HitRay,
		CombactState.State.HitWall: $HitWall,
		CombactState.State.Dead: $Dead,
	}
	override_states(enemy, name, BaseEnemy.Manager.Combact)
	set_enemy(enemy)

func set_target(type: String) -> void:
	states.get(CombactState.State.Walk).set_target(type)
