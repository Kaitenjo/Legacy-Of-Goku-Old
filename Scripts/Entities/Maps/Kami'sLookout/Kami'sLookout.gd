extends BaseMap

func _init(data: Dictionary = {}) -> void:
	zone = "Kami's Palace"
	map_name = "Kami's Lookout"
	music_path = "Kamis Lookout"

func _ready() -> void:
	move_sky_background()
	$YSort/Platforms/Left.init("Korin's Tower", 0, [
		Platform.FlyMovement.new(Direction.Directions.CN3, 1),
		Platform.FlyMovement.new(Direction.Directions.DOWN, 1),
	], Vector2(-200, -275))
	$YSort/Platforms/Right.init("Korin's Tower", 1, [
		Platform.FlyMovement.new(Direction.Directions.CN4, 1),
		Platform.FlyMovement.new(Direction.Directions.DOWN, 1),
	], Vector2(195, -275), Direction.Directions.RIGHT)
	if payload.get("Roof"):
		setup_roof()

func setup_roof():
	$RoofExternal.visible = false
	$Gate4/CollisionShape2D.disabled = false
	for node in $YSort.get_children():
		if node.get_name().substr(0, 4) == 'Roof':
			node.get_node("Collision").disabled = false
	for node in $YSort/OutOfBoundsRoof.get_children():
		node.disabled = false
		
func move_sky_background() -> void:
	$Tween.interpolate_property($ParallaxBackground/ParallaxLayer/Textures, "position", $ParallaxBackground/ParallaxLayer/Textures.position, Vector2(-2000, 0), 35 ,Tween.TRANS_LINEAR,  Tween.EASE_IN)
	$Tween.start()
	
func _process(delta: float) -> void:
	if $ParallaxBackground/ParallaxLayer/Textures.position.x < -1255:
		set_process(false)
		$Tween.stop_all()
		$ParallaxBackground/ParallaxLayer/Textures.position = Vector2(-1000, 0)
		move_sky_background()
		set_process(true)

func load_default_entities() -> void:
	load_npcs([
		NpcData.new("Popo/Classic", Vector2(-15, -175), {"Goku": [["Ehy Goku, What brings you here?"]], "Piccolo": [["You shouldn't be here, Kami won't be happy to see you"]], "Default":[["Who are supposed to be?"]]}).random_walk(),
		NpcData.new("Kami/Classic", Vector2(15, -200), {"Goku": [["Goku, you look good"]], "Piccolo": [["Get away from here, you are not welcome"]], "Default":[["..."]]}).path([BaseEntity.PathMovement.new(Direction.Directions.DOWN)]).no_animate_scouter()
	])
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	change_map("First Floor", Vector2(-112, 66) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.UP)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	change_map("First Floor", Vector2(-300, -32) + Vector2(0, body.position.y - $Gate2.position.y), Direction.Directions.RIGHT)

func _on_Gate3_body_entered(body: KinematicBody2D) -> void:
	change_map("First Floor", Vector2(85, -32) + Vector2(0, body.position.y - $Gate3.position.y), Direction.Directions.LEFT)

func _on_Gate4_body_entered(body: KinematicBody2D) -> void:
	change_map("First Floor", Vector2(-200, -92) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN)
