extends BaseMap

func _init() -> void:
	zone = "Master Roshi's Home"
	map_name = "Second Floor"
	
	music_path = "Let'sStayInside"
	events = [
		BaseEvent.new(funcref(self, "porn_magazine")),
	]

func porn_magazine() -> void:
	yield(Utility.pause(0), "completed")
	load_items([Item.ItemData.new("MasterRoshi/RaditzSaga:Porn Magazine #2", "keys", "Porn Magazine #2", Vector2(-50, 70))])

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "First Floor", Vector2(75, 78) + Vector2(body.position.x - $Gate1.position.x, 0), 2,  3)
