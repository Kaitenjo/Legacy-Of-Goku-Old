extends BaseMap

func _ready() -> void:
	move_sky_background()
	
func _init() -> void:
	zone = "Kami's Palace"
	map_name = "Kami's Lookout"
	music_path = "Kamis Lookout"
	limit_left = -10000
	limit_right = 10000
	limit_top = -10000
	limit_bottom = 10000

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
		
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(-112, 66) + Vector2(body.position.x - $Gate1.position.x, 0),Direction.Directions.UP, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(-300, -32) + Vector2(0, body.position.y - $Gate2.position.y), Direction.Directions.RIGHT, null)

func _on_Gate3_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(85, -32) + Vector2(0, body.position.y - $Gate3.position.y), Direction.Directions.LEFT, null)
