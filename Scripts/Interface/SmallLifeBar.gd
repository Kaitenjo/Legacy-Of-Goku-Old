extends TextureRect
class_name SmallLifeBar

func init(value: int, position: Vector2) -> SmallLifeBar:
	Events.connect("update_ux", self, "update_ux")
	hide()
	self.rect_position = position
	$Bar.max_value = value
	$Bar.value = value
	return self
	
func _ready():
	update_ux(Settings.ux)
	
func show() -> void:
	self.visible = true
	
func hide() -> void:
	self.visible = false
	
func update_value(val: int) -> void:
	Utility.animate($Bar, "value", $Bar.value, val, 0.1)

func update_ux(val: bool) -> void:
	var type = "3" if val else "2"
	texture = Utility.load_enemy_gui_texture(type + "/EnemyExternBar")
	$Bar.texture_under = Utility.load_enemy_gui_texture(type + "/EnemyEmptyBar")
	$Bar.texture_progress = Utility.load_enemy_gui_texture(type + '/EnemyFullBar')
	$Bar.rect_position.x = 4 if val else 2
	
