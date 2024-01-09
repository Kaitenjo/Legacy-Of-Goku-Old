extends Control

var item_id: String
	
func init(item_id: String, type: String, quantity: int) -> Control:
	self.item_id = item_id
	$Item.texture = Utility.load_item_texture(ItemsData.get_data(type, item_id).icon)
	$Label.text = str(quantity)
	return self

func select() -> void:
	$Selected.visible = true
	$Unselected.visible = false
	Events.emit_signal("select_item", item_id)

func unselect() -> void:
	$Selected.visible = false
	$Unselected.visible = true

func use() -> Dictionary:
	$Label.text = str(int($Label.text) - 1)
	return {
		"Quantity": int($Label.text),
		"Stats": ItemsData.get_data('Consumable', item_id).stats
	}
