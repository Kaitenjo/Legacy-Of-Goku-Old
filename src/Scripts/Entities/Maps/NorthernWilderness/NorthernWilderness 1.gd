extends BaseMap

func _init() -> void:
	zone = "Northern Wilderness"
	map_name = "Northern Wilderness 1"
	music_path = "Northern Mountains"
	
	
func load_default_entities() -> void:
	load_npcs([
		NpcData.new("Raditz/Classic", Vector2(0, -100), {
			"Goku" :[["Go away Kakarot, this map isn't finished yet"]],
			"Piccolo": [["Did you lost the way to the Mushroom Kingdom, Yoshi?"]], 
			"Vegeta": [["My prince, i'm sorry but this map hasn't been finished yet"]]}).path([BaseEntity.PathMovement.new(3)]).type("Enemy").exists_left_animation()
	])
	load_enemies([
		EnemyData.new("Eagle", Vector2(250, -150), 100, [BaseEnemy.PathMovement.new(0)])
	])
