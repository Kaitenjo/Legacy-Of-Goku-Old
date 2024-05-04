extends Node2D

func _ready():
	$YSort.add_child(get_tree().get_root().get_node('Control').player)
	var enemy = EnemyData.new("Wolf", Vector2(35, 860), 35, [BaseEnemy.PathMovement.new(0)])
	var actual_enemy: BaseEnemy = load(Paths.ENEMY).instance()
	actual_enemy.script = load(Paths.ENEMIES_SCRIPTS + enemy.name + ".gd")
	var a = actual_enemy.init(enemy.name, enemy.position, enemy.increase, $Navigation2D, enemy.path, enemy.direction, enemy.left_animation, enemy.is_boss, enemy.random_walk)
	$YSort.add_child(a) 
