extends Control

class_name ChangeCharacterButton

var character_name: String
var character_Available: bool

func init(character_name: String, character_Available: bool, sprite_path: String) -> void:
	self.character_name = character_name
	self.character_Available = character_Available
	var sprite: AnimatedSprite = Utility.load_sprite(character_name + "/" + sprite_path)
	sprite.position -= sprite.offset
	sprite.set_name("Sprite")
	add_child(sprite)
	unselect()
	
func select() -> void:
	if character_Available:
		$Sprite.modulate = "ffffff"
		$Sprite.play("Walk Down")
	else:
		$Sprite.play("UnAvailable")
	$Icons.visible = true

func unselect() -> void:
	if character_Available:
		$Sprite.modulate = "828282"
		$Sprite.play("Cutscene Stand Down")
	else:
		$Sprite.play("UnAvailable")
	$Icons.visible = false
