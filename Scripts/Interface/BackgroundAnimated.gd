extends Control

export var texture_path: String = ""

func _ready() -> void:
	var texture_stream: Texture = load(texture_path)
	for child in $Textures.get_children(): child.texture = texture_stream
	move()

func move() -> void:
	yield(Utility.animate($Textures, "rect_position", $Textures.rect_position, Vector2(-767, -766), 10), "completed")
	$Textures.rect_position = Vector2()
	move()
