
extends Node
class_name GameData

static func get_new_save_file() -> SaveFile:
	return SaveFile.new(true, true, "Goku", "Space", "Space", 0, 0, {}, {}, {})

class SaveFile:
	var tutorial: Tutorial 
	var character: String
	var map: String
	var area: String
	var position: Vector2
	var inventory: Inventory
	
	func _init(checkpoint: bool, map_access_point: bool, character: String, map: String, area: String, x: float, y: float, equipment: Dictionary, keys: Dictionary, consumable: Dictionary):
		self.tutorial = Tutorial.new(checkpoint, map_access_point)
		self.character = character
		self.map = map
		self.area = area
		self.position = Vector2(x, y)
		self.inventory = Inventory.new(equipment, keys, consumable)
		
class Tutorial:
	var checkpoint: bool
	var map_access_point: bool
	
	func _init(checkpoint: bool, map_access_point: bool):
		self.checkpoint = checkpoint
		self.map_access_point = map_access_point

class Inventory:
	var equipment: Dictionary
	var keys: Dictionary
	var consumable: Dictionary

	func _init(equipment: Dictionary = {}, keys: Dictionary = {}, consumable: Dictionary = {}):
		self.equipment = equipment
		self.keys = keys
		self.consumable = consumable
	
	func is_empty() -> bool:
		return equipment.empty() and keys.empty() and consumable.empty()
	
	func clone() -> Inventory:
		return Inventory.new(equipment.duplicate(true), keys.duplicate(true), consumable.duplicate(true))
 
static func get_updates() -> Dictionary: 
	return {
	  "1": {
		"Kami's Lookout": {
		  "Korin's Tower": {
			"Actual Event": 0,
			"Event Occurring": false,
			"Items": {},
			"Npcs": {}
		  }
		}
	  }
	}
		
#region maps
static func get_areas() ->  Dictionary:
	return {
		"Space": {
			"Space":{
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"East District 439": {
			"East District 439" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Grandpa Gohan's House": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Kitchen": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Living Room": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Gohan's Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Goku's Room": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Cave":{
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Ravine": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Eastern Forest 1": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {
					"0": true
				},
				"Npcs": {}
			},
			"Eastern Forest 2": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Eastern Forest 3": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"Master Roshi's Island": {
			"Kame House" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"First Floor": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Second Floor": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"Northern Wilderness": {
			"Raditz's Landing Site" : {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Mountains" : {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Northern Wilderness 1" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"West City": {
			"Center": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"Kami's Lookout": {
			"Kami's Lookout" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"First Floor" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Throne Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Holy Water Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Second Floor" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Korin's Tower" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			},
			"Bedroom" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		},
		"Other World": {
			"North Kai's Planet" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": {},
				"Npcs": {}
			}
		}
	}
	
class Map:
	var actual_event: int
	var is_event_occurring: bool
	var items: Dictionary
	var npcs: Dictionary

	func _init(actual_event: int, is_event_occurring: bool, items: Dictionary = {}, npcs: Dictionary = {}):
		self.actual_event = actual_event
		self.is_event_occurring = is_event_occurring
		self.items = items
		self.npcs = npcs

class MissionData:
	var items: Array
	var npcs: Array

	func _init(items: Array, npcs: Array = []):
		self.items = items
		self.npcs = npcs
		
static func get_world_map() -> Dictionary:
	return {
		"East District 439": { "Unlocked" : true, "Goal": true },
		"Master Roshi's Island": { "Unlocked" : false, "Goal": false },
		"Northern Wilderness": { "Unlocked" : false, "Goal": false },
		"Kami's Lookout": { "Unlocked" : true, "Goal": false },
		"West City": { "Unlocked" : true, "Goal": false },
	}

class WorldMapArea:
	var unlocked: bool
	var goal: bool
	
	func _init(unlocked: bool, goal: bool):
		self.unlocked = unlocked
		self.goal = goal
#endregion maps
		
#region characters
static func get_characters() -> Dictionary:
	return {
		"Goku": {
			"Available" : true,
			"Sprite" : "Classic",
			"Statistics" : {
				"Level" : 1,
				"Max Health": 20,
				"Health" : 20,
				"Max Energy": 30,
				"Energy": 30,
				"Attack": 5,
				"Power" : 2,
				"Endurance": 7,
				"Shield": 7,
				"Exp Next Level": 50,
				"Exp": 0,
				"Exp Increase": 50
			}
		},
		"Piccolo": {
			"Available" : true,
			"Sprite" : "Classic",
			"Statistics" : {
				"Level" : 1,
				"Max Health": 40,
				"Health" : 40,
				"Max Energy": 50,
				"Energy": 50,
				"Attack": 3,
				"Power" : 3,
				"Endurance": 3,
				"Shield": 3,
				"Exp Next Level": 20,
				"Exp": 10,
				"Exp Increase": 30
			}
		},
		"Vegeta": {
			"Available" : true,
			"Sprite" : "Android",
			"Statistics" : {
				"Level" : 1,
				"Max Health": 40,
				"Health" : 40,
				"Max Energy": 50,
				"Energy": 50,
				"Attack": 3,
				"Power" : 3,
				"Endurance": 3,
				"Shield": 3,
				"Exp Next Level": 20,
				"Exp": 10,
				"Exp Increase": 30
			}
		}
	}

class Character:
	var available: bool
	var sprite: String
	var stats: PlayerStats
	
	func _init(available: bool, sprite: String, level: int = 0, max_health: int = 0, health: int = 0, max_energy: int = 0, energy: int = 0, attack: int = 0, power: int = 0, endurance: int = 0, shield: int = 0, exp_next_level: int = 0, experience: int = 0, exp_incrase: int = 0):
		self.available = available
		self.sprite = sprite
		self.stats = PlayerStats.new(level, max_health, health, max_energy, energy, attack, power, endurance, shield, exp_next_level, experience, exp_incrase) 

class PlayerStats:
	var level: int
	var max_health: int
	var health: int
	var max_energy: int
	var energy: int
	var attack: int
	var power: int
	var endurance: int
	var shield: int
	var exp_next_level: int
	var experience: int
	var exp_incrase: int

	func _init(level: int, max_health: int, health: int, max_energy: int, energy: int, attack: int, power: int, endurance: int, shield: int, exp_next_level: int, experience: int, exp_incrase):
		self.level = level 
		self.max_health = max_health 
		self.health = health 
		self.max_energy = max_energy 
		self.energy = energy 
		self.attack = attack 
		self.power = power 
		self.endurance = endurance 
		self.shield = shield
		self.exp_next_level = exp_next_level 
		self.experience = experience 
		self.exp_incrase = exp_incrase 
		
static func get_characters_unlocked() -> Dictionary:
	return {
		"Goku": true,
		"Piccolo": false,
		"Vegeta": true
	}
#endregion characters
	
class Settings:
	var audio: Audio
	var text_speed: int
	var zoom_camera
	var ux: bool
	var version: int
	
	func _init(music: int, sfx: int, text_speed: int, zoom_camera: int, ux: bool, version: int = 0):
		self.audio = Audio.new(music, sfx)
		self.text_speed = text_speed
		self.zoom_camera = zoom_camera
		self.ux = ux
		self.version = version

class Audio:
	var music: int
	var sfx: int
	
	func _init(music: int, sfx: int):
		self.music = music 
		self.sfx = sfx
