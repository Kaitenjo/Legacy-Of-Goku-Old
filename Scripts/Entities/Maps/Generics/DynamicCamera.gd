extends KinematicBody2D

var tween: Tween

func init(new_position: Vector2, bounds: Player.CameraBounds = Player.CameraBounds.new(), zoomed_out: bool = false) -> KinematicBody2D:
	position = new_position
	set_bounds(bounds)
	$Camera.current = true
	$Camera.zoom = Settings.zoom_camera if zoomed_out else (Vector2(0.4, 0.4) / Settings.resolution)
	set_name("Camera")
	return self

func set_bounds(bounds: Player.CameraBounds) -> void:
	$Camera.limit_left = bounds.left
	$Camera.limit_right = bounds.right
	$Camera.limit_bottom = bounds.bottom
	$Camera.limit_top = bounds.top
		
func move(movements: Array) -> void:
	for movement in movements:
		tween = Tween.new()
		yield(Utility.animate(self, "position", position, movement[0], movement[1], tween), "completed")
		
func stop() -> void:
	tween.stop_all()

func slow_down() -> void:
	yield(Utility.animate(self, "position", self.position, self.position + Vector2(-4200, 0), 1.5), "completed")
		
func zoom_out() -> void:
	yield(Utility.animate($Camera, "zoom" , $Camera.zoom,  Vector2(0.4, 0.4) / Settings.resolution, 1), "completed")
		
func zoom_in() -> void:
	yield(Utility.animate($Camera, "zoom" , $Camera.zoom, Settings.zoom_camera, 1), "completed")
		
func enable_smoothing() -> void:
	$Camera.smoothing_enabled = true

func disable_smoothing() -> void:
	$Camera.smoothing_enabled = false
	
