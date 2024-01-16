extends Control
class_name ItemInventory

var item_id: String
	
func init(item_id: String, type: String, quantity: int) -> Control:
	self.item_id = item_id
	$Item.texture = Utility.load_item_texture(ItemsData.get_info(type, item_id).icon)
	$Label.text = str(quantity)
	return self

func select() -> void:
	$Selected.visible = true
	$Unselected.visible = false
	Events.emit_signal("select_item", item_id)

func unselect() -> void:
	$Selected.visible = false
	$Unselected.visible = true

func use() -> UseData:
	$Label.text = str(int($Label.text) - 1)
	return UseData.new(int($Label.text), ItemsData.get_info('consumable', item_id).stats)

class UseData:
	var quantity: int
	var stats: ItemsData.Stats

	func _init(quantity: int, stats: ItemsData.Stats):
		self.quantity = quantity
		self.stats = stats
