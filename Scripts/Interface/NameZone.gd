extends Control

func _ready() -> void:
	self.rect_scale *= Settings.resolution
	yield(Utility.pause(0.001), "completed")
	$Label.rect_position.x -= ($Label.rect_size.x/2 - $Label.rect_pivot_offset.x)
	yield(Utility.pause(2), "completed")
	$Label.text = ""
	yield(Utility.animate($Sprite, "rect_scale", $Sprite.rect_scale, Vector2($Sprite.rect_scale.x, 0), 0.5), "completed")
	Events.emit_signal("close_name_zone")
	
func init(name_area: String) -> Control:
	$Label.text = name_area
	return self
