extends BaseMap

func _init() -> void:
	zone = "Korin's Tower"
	map_name = "Korin's Tower"
	music_path = "Kamis Lookout"
	
func _ready() -> void:
	move_sky_background()
	$YSort/Platforms/Left.init("Kami's Lookout", 0, [
		Platform.FlyMovement.new(Direction.Directions.CN1, 1),
		Platform.FlyMovement.new(Direction.Directions.UP, 1),
	], Vector2(-603, 40))
	$YSort/Platforms/Right.init("Kami's Lookout", 1, [
		Platform.FlyMovement.new(Direction.Directions.CN2, 1),
		Platform.FlyMovement.new(Direction.Directions.UP, 1),
	], Vector2(592, 40), Direction.Directions.RIGHT)

func move_sky_background() -> void:
	$Tween.interpolate_property($ParallaxBackground/ParallaxLayer/Textures, "position", $ParallaxBackground/ParallaxLayer/Textures.position, Vector2(-2000, 0), 35 ,Tween.TRANS_LINEAR,  Tween.EASE_IN)
	$Tween.start()

func _process(delta: float) -> void:
	if $ParallaxBackground/ParallaxLayer/Textures.position.x < -905:
		set_process(false)
		$Tween.stop_all()
		$ParallaxBackground/ParallaxLayer/Textures.position = Vector2(-650, 0)
		move_sky_background()
		set_process(true)
		
func load_default_entities() -> void:
	load_npcs([NpcData.new("Korin/Classic", Vector2(-22, 2), {"Default" :[["Sorry, i have no beans at the moment"]]}).path([BaseEntity.PathMovement.new(Direction.Directions.DOWN)]).no_animate_scouter()])
