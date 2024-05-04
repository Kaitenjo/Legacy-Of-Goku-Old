extends Control

var tween: Tween
	
func init(image: String, key: String = 'Q') -> void:
	set_texture(image)
	$TextureRect/Control.init(key)
	change_movement(-7.5)
	hide()

func set_texture(image: String) -> void:
	$TextureRect.texture = Utility.load_key_label_texture(image)
	
func show() -> void:
	self.visible = true
	tween.set_active(true)

func hide() -> void:
	self.visible = false
	tween.set_active(false)
	
func change_movement(target: float) -> void:
	tween = Tween.new()
	yield(Utility.animate(self, "rect_position", self.rect_position, Vector2(self.rect_position.x, self.rect_position.y + target), 0.5, tween), "completed")
	change_movement(7.5 if target == -7.5 else - 7.5)

