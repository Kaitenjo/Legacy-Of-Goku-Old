extends Node

var items_data: GameData.Inventory = GameData.Inventory.new({}, 
	{
		"Porn Magazine #1": ItemData.new('PornMagazine1', 'PornMagazine1', 'Whoa, this one has quite a cover!', 'ObtainedItem1'),
		"Porn Magazine #2": ItemData.new('PornMagazine2', 'PornMagazine2', 'What an interesting magazine...', 'ObtainedItem1'),
		"Porn Magazine #3": ItemData.new('PornMagazine3', 'PornMagazine3', 'You better keep Gohan from seeing this magazine!', 'ObtainedItem1')
	},
	{
		"Senzu Bean": ConsumableItemData.new("Senzu", "Large Senzu", "A magic bean donated by Korin. It restores all your life and energy", 'ObtainedItem1', 9223372036854775807, 9223372036854775807)
	}
)

func get_info(item_class: String, item_name: String) -> ItemData: 
	return items_data[item_class].get(item_name)

class ItemData:
	var icon: String
	var description_icon: String
	var description: String
	var sound_path: String
	
	func _init(icon: String, description_icon: String, description: String, sound_path: String):
		self.icon = icon
		self.description_icon = description_icon
		self.description = description
		self.sound_path = sound_path

class ConsumableItemData extends ItemData:
	var stats: Stats
		
	func _init(icon: String, description_icon: String, description: String, sound_path: String, health: int, energy: int = 0, attack: int = 0, power: int = 0, endurance: int = 0).(icon, description_icon, description, sound_path):
		self.stats = Stats.new(health, energy, attack, power, endurance)

class Stats:
	var health: int
	var energy: int
	var attack: int
	var power: int
	var endurance: int
	
	func _init(health: int, energy: int, attack: int, power: int, endurance: int):
		self.health = health
		self.energy = energy
		self.attack = attack
		self.power = power
		self.endurance = endurance
		
