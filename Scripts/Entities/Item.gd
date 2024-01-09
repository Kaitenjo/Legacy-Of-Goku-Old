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
		$Item.texture = load(Paths.ITEMS_TEXTURES + ItemsData.get_data(item_class, item_name).icon + ".png")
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
		if chest:
			$Chest.play("Open")
			AudioManager.play_environment_sound("OpenChest")
		else:
			$Item.texture = null
			$HitBox.disabled = true
		var item: ItemsData.ItemData = ItemsData.get_data(item_class, item_name)
		Events.emit_signal("open_interface", "ObtainedItem", [item_class, item_name, item.sound_path])
		Events.emit_signal("show_item", item.icon)
		Events.emit_signal("get_item")
		Events.emit_signal("update_state_item", id)

func enable_input() -> void:
	set_process_input(true)
	$CommandLabel/Control.show()
	
func disable_input() -> void:
	set_process_input(false)
	$CommandLabel/Control.hide()
			
func _on_Area2D_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("player_enter", self)

func _on_Area2D_body_exited(body: KinematicBody2D) -> void:
	Events.emit_signal("player_leave", self)
	if chest:
		if $Chest.animation == "Open":
			$Area2D.queue_free()
	else:
		if not $Item.texture:
			$Area2D.queue_free()
