extends Control

var item_id: String
	
func init(item_id: String, type: String, quantity: int) -> Control:
	self.item_id = item_id
	$Item.texture = Utility.load_item_texture(Info.get_items()[type][item_id]["Icon"])
	$Label.text = str(quantity)
	return self

func select() -> void:
	$Selected.visible = true
	$Unselected.visible = false
	Events.emit_signal("select_item", item_id)

func unselect() -> void:
	$Selected.visible = false
	$Unselected.visible = true

func use() -> Array:
	$Label.text = str(int($Label.text) - 1)
	return [int($Label.text), Info.get_items()["Consumable"][item_id]["Bonus Stats"]]
