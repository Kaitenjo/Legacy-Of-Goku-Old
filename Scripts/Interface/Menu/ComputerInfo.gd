extends Node2D
class_name ComputerInfo

static func get_npc_stats_data(npc_name: String) -> ScouterStats:
	var npc_data: Dictionary = {
		"Chichi/Classic": ScouterStats.new(0, 0, 0, 0),
		"Turtle/Classic": ScouterStats.new(0, 0, 0, 0),
		"Gohan/Kid": ScouterStats.new(0, 0, 0, 0),
		"Krilin/Classic": ScouterStats.new(0, 0, 0, 0),
		"Bulma/Classic": ScouterStats.new(0, 0, 0, 0),
		"MasterRoshi/RaditzSaga": ScouterStats.new(0, 0, 0, 0),
		"Raditz/Classic": ScouterStats.new(1000, 50, 60, 35)
	}
	return npc_data.get(npc_name)

static func get_display_info(entity_name) -> DisplayInfo:
	var data: Dictionary = {
		"Snake": DisplayInfo.new(false, ""),
		"Wolf": DisplayInfo.new(false, ""),
		"Eagle": DisplayInfo.new(false, ""),
		"Tigerman": DisplayInfo.new(false, ""),
		"T-Rex": DisplayInfo.new(false, ""),
		"Goku/Classic": DisplayInfo.new(true, ""),
		"Piccolo/Classic": DisplayInfo.new(true, ""),
		"Vegeta/Android": DisplayInfo.new(true, ""),
		"Chichi/Classic": DisplayInfo.new(true, ""),
		"Turtle/Classic": DisplayInfo.new(true, ""),
		"Gohan/Kid": DisplayInfo.new(true, ""),
		"Krilin/Classic": DisplayInfo.new(true, ""),
		"Bulma/Classic": DisplayInfo.new(true, ""),
		"MasterRoshi/RaditzSaga": DisplayInfo.new(true, ""),
		"Raditz/Classic": DisplayInfo.new(true, "")
	}
	return data.get(entity_name)

class ScouterStats:
	var health: int
	var attack: int
	var power: int
	var endurance: int

	func _init(health: int, attack: int, power: int, endurance: int):
		self.health = health
		self.attack = attack
		self.power = power
		self.endurance = endurance
		
class DisplayInfo:
	var icon: bool
	var description: String

	func _init(icon: bool, description: String):
		self.icon = icon
		self.description = description
