extends Control

const ITEM_INVENTORY_HEIGHT: int = 17
const ITEM_INVENTORY_WIDTH: int = 16
const ITEMS_FOR_ROW: int = 6

const options: Dictionary = {
	"Previous": "Status",
	"Next": "Settings",
}

var inventory: Dictionary
var actual_element: int = 0
var last_row_elements: Array = []
var inside: bool = false
var empty: bool = false
var actual_type: String

func _ready():
	disable_input()
	Events.connect("select_item", self, "select_item")
	
func init(new_inventory: Dictionary) -> void:
	inventory = new_inventory
	initialize_inventory("Consumable")
	
func initialize_inventory(new_type: String) -> void:
	disable_input()
	actual_type = new_type
	reset()
	
	if actual_type == "Consumable":
		$Categories/Control2.unselect()
		$Categories/Control.select()
	else:
		$Categories/Control.unselect()
		$Categories/Control2.select()
		
	if not inventory[actual_type].empty():
		
		var items: Array = []
		for key in inventory[actual_type].keys():
			items.append(load(Paths.ITEM_INVENTORY).instance().init(key, actual_type, inventory[actual_type][key]))
			
		var rows_number = ceil(inventory[actual_type].keys().size()/float(ITEMS_FOR_ROW))
		
		var x = 0
		var y = 0
		
		for i in range(0, rows_number - 1):
			for j in range(0, ITEMS_FOR_ROW):
				items[0].position = Vector2(x, y)
				$Items.add_child(items[0])
				items.remove(0)
				x += ITEM_INVENTORY_WIDTH
			x = 0
			y += ITEM_INVENTORY_HEIGHT
		
		var last_row_number_elements = inventory[actual_type].keys().size()%ITEMS_FOR_ROW
		if last_row_number_elements == 0: last_row_number_elements = ITEMS_FOR_ROW
			
		for i in range(0, last_row_number_elements):
			items[0].rect_position = Vector2(x, y)
			$Items.add_child(items[0])
			items.remove(0)
			x += ITEM_INVENTORY_WIDTH
			last_row_elements.append(inventory[actual_type].keys().size() - i - 1)
		
	else:
		empty = true
		$NoItemsLabel.init("Inventory is empty!")
		$AnimatedSprite.visible = false
		
	set_process_input(true)
	
func _input(_event: InputEvent) -> void:
	if not empty:
		if inside:
			if Input.is_action_just_pressed("back"):
				inside = false
				$AnimatedSprite.play("unselected")
				$Items.get_child(actual_element).unselect()
				Events.emit_signal("enable_input_menu")
			elif Input.is_action_just_pressed("interaction") and actual_type == "Consumable":
				var data: Dictionary = $Items.get_child(actual_element).use()
				Events.emit_signal("item_used", data.get("Stats"))
				if data.get("Quantity") == 0: delete_item()
				else: inventory.get(actual_type)[$Items.get_child(actual_element).item_id] -= 1
				Events.emit_signal("update_actual_character_data")
			else:
				if Input.is_action_pressed("move_down"):
					$Items.get_child(actual_element).unselect()
					if not actual_element in last_row_elements:
						if actual_element + ITEMS_FOR_ROW > $Items.get_children().size() - 1: actual_element = $Items.get_children().size() - 1
						else: actual_element += ITEMS_FOR_ROW
					else: actual_element %= ITEMS_FOR_ROW
						
				elif Input.is_action_pressed("move_up"):
					$Items.get_child(actual_element).unselect()
					if actual_element - ITEMS_FOR_ROW < 0:
						if last_row_elements.size() - 1 >= actual_element: actual_element = $Items.get_children().size() - last_row_elements.size() + actual_element
						else:  actual_element = $Items.get_children().size() - 1
					else: actual_element -= ITEMS_FOR_ROW
				
				elif Input.is_action_pressed("move_left"):
					$Items.get_child(actual_element).unselect()
					if actual_element - 1 < 0: actual_element = $Items.get_children().size() - 1
					else: actual_element -= 1
				
				elif Input.is_action_pressed("move_right"):
					$Items.get_child(actual_element).unselect()
					if actual_element + 1 > $Items.get_children().size() - 1: actual_element = 0
					else: actual_element += 1
						
				$Items.get_child(actual_element).select()
		else:
			if Input.is_action_just_pressed("interaction"):
				inside = true
				Events.emit_signal("disable_input_menu")
				$AnimatedSprite.play("selected")
				$Items.get_child(actual_element).select()
	if Input.is_action_just_pressed("base_attack"):
		initialize_inventory("Consumable" if actual_type == "Keys" else "Keys")

func disable_input() -> void:
	set_process_input(false)

func enable_input() -> void:
	set_process_input(true)
	
func select_item(item_id: String) -> void:
	var item: ItemsData.ItemData = ItemsData.get_data(actual_type, item_id)
	$TextureRect.texture = Utility.load_item_texture(item.description_icon)
	$Name.clear()
	$Description.clear()
	$Name.init(item_id, 20, "Center")
	$Description.init(item.description, 30)
	
func delete_item() -> void:
	disable_input()
	$Items.get_child(actual_element).unselect()
	inventory[actual_type].erase($Items.get_child(actual_element).item_id)
	
	if $Items.get_children().size() == 1:
		$NoItemsLabel.init("Inventory is empty!")
		$AnimatedSprite.visible = false
		$Items.get_child(actual_element).queue_free()
		$TextureRect.texture = null
		$Name.clear()
		$Description.clear()
		Events.emit_signal("enable_input_menu")
	elif actual_element == $Items.get_children().size() - 1:
		$Items.get_child(actual_element).queue_free()
		actual_element -= 1
		$Items.get_child(actual_element).select()
		set_process_input(true)
	else:
		$Items.get_child(actual_element + 1).select()
		for i in range($Items.get_children().size() - 1, actual_element, -1):
			$Items.get_child(i).position = $Items.get_child(i - 1).position
		$Items.get_child(actual_element).queue_free()
		set_process_input(true)

func reset() -> void:
	$NoItemsLabel.clear()
	$AnimatedSprite.visible = true
	actual_element = 0
	last_row_elements = []
	empty = false
	inside = false
	$AnimatedSprite.play("unselected")
	Events.emit_signal("enable_input_menu")
	$TextureRect.texture = null
	$Name.clear()
	$Description.clear()
	for item in $Items.get_children(): item.queue_free()
