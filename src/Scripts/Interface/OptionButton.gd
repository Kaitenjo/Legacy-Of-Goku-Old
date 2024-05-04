extends Control

export var text: String = ""
export var icons: bool = true

var unselected_option_color: String = "ffffff"
var selected_option_color: String = "f89018"

func _ready() -> void:
	$Label.text = text
	unselect()

func disable() -> void:
	unselected_option_color = "a0a0a0"
	selected_option_color = "cc7314"

func is_disabled() ->  bool:
	return true if unselected_option_color == "a0a0a0" else false
	
func update_label(text: String) -> void:
	$Label.text = text
	
func unselect() -> void:
	$Label.set("custom_colors/font_color", unselected_option_color)
	if icons: $Icons.visible = false

func select() -> void:
	$Label.set("custom_colors/font_color", selected_option_color)
	if icons: $Icons.visible = true
