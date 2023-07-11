extends Node2D

var a: int
func _ready():
	print(a)
#	var npc = load("res://Scenes/Entities/BaseNpc.tscn").instance().init("Goku/Classic", Vector2(100, 100), $Navigation2D, {}, [
#		BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(200, 100)), 
#		BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(100, 100))
#	])
#	$YSort.add_child(npc)
#	load_enemies([
#		EnemyData.new("Snake", Vector2(186, 627), 35, [
#			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-186, 705)), 
#			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(-186, 627))
#	])])
#
#func load_enemies(enemies: Array) ->  void:
#	var enemy_scene = load(Paths.ENEMY)
#	var actual_enemy: BaseEnemy
#	for enemy in enemies:
#		actual_enemy = enemy_scene.instance()
#		actual_enemy.script = load(Paths.ENEMIES_SCRIPTS + enemy.name + ".gd")
#		$YSort.add_child(actual_enemy.init(enemy.name, enemy.position, enemy.increase, $Navigation2D, enemy.path, enemy.direction, enemy.left_animation, enemy.is_boss))
