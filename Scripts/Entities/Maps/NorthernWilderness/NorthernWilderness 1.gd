extends BaseMap

func _init() -> void:
	zone = "Northern Wilderness"
	map_name = "Northern Wilderness 1"
	music_path = "Northern Mountains"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000
	
func load_standard_entities() -> void:
	load_npcs([
		NpcData.new("Raditz/Classic", Vector2(0, -100), {
			"Goku" :[["Go away Kakarot, this map isn't finished yet"]],
			"Piccolo": [["Did you lost the way to the Mushroom Kingdom, Yoshi?"]], 
			"Vegeta": [["My prince, i'm sorry but this map hasn't been finished yet"]]}, [BaseEntity.PathMovement.new(3)], "Enemy", false, null, true)
	])
	load_enemies([
		EnemyData.new("Eagle", Vector2(250, -150), 100, [BaseEnemy.PathMovement.new(0)])
	])
