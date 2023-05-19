extends StaticBody2D

export var id: int = 0
export var chest: bool = false
export var item_class: String = ""
export var item_name: String = ""

func _ready() -> void:
	set_process_input(false)
	$CommandLabel/Control.init("Ally")
	if chest:
		$Chest.visible = true
	else:
		$Item.texture = load(Paths.ITEMS_TEXTURES + Info.get_items()[item_class][item_name]["Icon"] + ".png")
		$Item.visible = true

func init(id: int , item_class: String, item_name: String, position: Vector2) -> StaticBody2D:
	self.id = id
	self.item_class = item_class
	self.item_name = item_name
	self.position = position
	return self
	
func set_state_item(closed: bool) -> void:
	if not closed:
		if chest:
			$Chest.play("Open")
			$Area2D.queue_free()
		else:
			$Item.texture = null
			$HitBox.disabled = true
			$Area2D.queue_free()
			
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interaction"):
		disable_input()
		Events.emit_signal("player_exited", self)
		if chest:
			$Chest.play("Open")
			AudioManager.play_environment_sound("OpenChest")
		else:
			$Item.texture = null
			$HitBox.disabled = true
		Events.emit_signal("open_interface", "ObtainedItem", [item_class, item_name, Info.get_items()[item_class][item_name]["Sound Path"]])
		Events.emit_signal("show_item", Info.get_items()[item_class][item_name]["Icon"])
		Events.emit_signal("get_item")
		Events.emit_signal("update_state_item", id)

func enable_input() -> void:
	set_process_input(true)
	$CommandLabel/Control.show()
	
func disable_input() -> void:
	set_process_input(false)
	$CommandLabel/Control.hide()
			
func _on_Area2D_body_entered(body: KinematicBody2D) -> void:
	enable_input()
	Events.emit_signal("player_entered", self)

func _on_Area2D_body_exited(body: KinematicBody2D) -> void:
	disable_input()
	Events.emit_signal("player_exited", self)
	if chest:
		if $Chest.animation == "Open":
			$Area2D.queue_free()
	else:
		if not $Item.texture:
			$Area2D.queue_free()
