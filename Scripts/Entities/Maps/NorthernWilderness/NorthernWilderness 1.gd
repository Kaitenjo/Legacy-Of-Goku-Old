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
	$YSort.add_child(load(Paths.NPC).instance().init("Raditz", "Raditz/Classic",  Vector2(0, -100), Direction.Directions.DOWN, {"Goku" :[["Go away Kakarot, this map isn't finished yet"]], "Piccolo": [["Did you lost the way to the Mushroom Kingdom, Yoshi?"]], "Vegeta": [["My prince, i'm sorry but this map hasn't been finished yet"]]}, "Raditz", "Enemy"))
