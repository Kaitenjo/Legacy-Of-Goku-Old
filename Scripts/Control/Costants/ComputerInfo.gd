extends Node2D

var NPC_DATA: Dictionary = {
	"Chichi/Classic": ScouterStats.new(0, 0, 0, 0),
	"Turtle/Classic": ScouterStats.new(0, 0, 0, 0),
	"Gohan/Kid": ScouterStats.new(0, 0, 0, 0),
	"Krilin/Classic": ScouterStats.new(0, 0, 0, 0),
	"Bulma/Classic": ScouterStats.new(0, 0, 0, 0),
	"MasterRoshi/RaditzSaga": ScouterStats.new(0, 0, 0, 0),
	"Raditz/Classic": ScouterStats.new(1000, 50, 60, 35)
}

var DISPLAY_DATA: Dictionary = {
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

func get_npc_stats_data(npc_name: String) -> ScouterStats:
	return NPC_DATA.get(npc_name)

func get_display_info(entity_name) -> DisplayInfo:
	return DISPLAY_DATA.get(entity_name)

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
