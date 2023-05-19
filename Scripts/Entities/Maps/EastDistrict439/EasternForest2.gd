extends BaseMap

func _init() -> void:
	zone = "Eastern Forest"
	map_name = "Eastern Forest 2"
	music_path = "EastDistrict439"
	limit_left = -380
	limit_right = 2000
	limit_top = 0
	limit_bottom = 1500

func load_standard_entities() -> void:
	load_enemies([
		EnemyData.new("Tigerman", Vector2(245, 595), 50, [BaseEnemy.PathMovement.new(1)]),
		EnemyData.new("Tigerman", Vector2(390, 765), 50, [BaseEnemy.PathMovement.new(2)]),
		EnemyData.new("Snake", Vector2(520, 645), 45, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(625, 730)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(520, 645))
		]),
		EnemyData.new("Tigerman", Vector2(740, 660), 50, [BaseEnemy.PathMovement.new(3)]),
		EnemyData.new("Tigerman", Vector2(990, 860), 50, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(), 0, 6), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(930, 875)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(990, 862))
		]),
		EnemyData.new("Tigerman", Vector2(990, 882), 50, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(930, 905)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(990, 882)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(), 0, 4), 
		]),
		EnemyData.new("Tigerman", Vector2(925, 920), 40, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(900, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 0.5),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(867.5, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 0.75), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(850, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 1), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(), 0, 1), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(862.5, 920)),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 1),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(887.5, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 0.5), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(925, 920), 0), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(), 0, 1), 
		]),
		EnemyData.new("Wolf", Vector2(760, 920), 60, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(530, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(530, 950)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(760, 950)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(760, 920)), 
		]),
		EnemyData.new("Wolf", Vector2(530, 950), 60, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(760, 950)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(760, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(530, 920)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(530, 950)), 
		]),
		EnemyData.new("Eagle", Vector2(535, 980), 120, [BaseEnemy.PathMovement.new(2)]),
		EnemyData.new("Eagle", Vector2(450, 840), 120, [BaseEnemy.PathMovement.new(3)]),
		EnemyData.new("Snake", Vector2(200, 860), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(300, 860)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(200, 860))
		]),
		EnemyData.new("Eagle", Vector2(1500, 750), 140, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(1600, 850)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(1600, 960)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(1500, 1050)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(1350, 1050)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(1500, 1050)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(1600, 960)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(1600, 850)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(1500, 750)), 
		]),
		EnemyData.new("Snake", Vector2(1000, 1275), 45, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(1250, 1150)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(1000, 1275))
		]),
		EnemyData.new("Snake", Vector2(1250, 1050), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(1000, 1140)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(1250, 1050))
		]),
		EnemyData.new("Wolf", Vector2(525, 1330), 60, [
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(650, 1330)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(730, 1300)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(), 0, 2), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(650, 1330)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(500, 1330)), 
		]),
		EnemyData.new("Tigerman", Vector2(770, 1200), 50, [
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(770, 1400)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(770, 1200))
		]),
		EnemyData.new("Tigerman", Vector2(680, 1400), 50, [
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(680, 1200)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(680, 1400))
		]),
		EnemyData.new("Tigerman", Vector2(500, 1280), 50, [BaseEnemy.PathMovement.new(1)]),
		EnemyData.new("Tigerman", Vector2(500, 1380), 50, [BaseEnemy.PathMovement.new(1)])
	])

#
#	enemies.append(wolf_scene.instance())
#	enemies[16].init(Vector2(500, 1330), [Vector2(1, 0), 1, 3, Vector2(1, -0.5), 1, 3, Vector2(), 1, 2, Vector2(-1, 0.5), 0, 3, Vector2(-1, 0), 0, 3], 1, "Walk", 60)
#
#	enemies.append(tigerman_scene.instance())
#	enemies[18].init(Vector2(782, 1200), [Vector2(0, 1), 3, 1.3, Vector2(0, -1), 2, 1.3], 1, "Stand", 50)
#
#	enemies.append(tigerman_scene.instance())
#	enemies[19].init(Vector2(680, 1400), [Vector2(0, -1), 2, 1.5, Vector2(0, 1), 3, 1.5], 2, "Stand", 50)

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Eastern Forest 1", Vector2(1248, 493) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.UP, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Eastern Forest 3", Vector2(85, 128) + Vector2(0, body.position.y - $Gate2.position.y), Direction.Directions.LEFT, null)
