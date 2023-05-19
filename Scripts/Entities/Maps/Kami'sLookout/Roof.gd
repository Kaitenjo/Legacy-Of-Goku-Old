extends BaseMap

func _ready() -> void:
	move_sky_background()
	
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

func _init() -> void:
	map_name = "Roof"
	zone = "Kami's Palace"
	music_path = "Kamis Lookout"
	limit_left = -10000
	limit_right = 10000
	limit_top = -10000
	limit_bottom = 10000

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(-200, -92) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)
