extends Node
class_name GameData

static func get_new_save_file() -> SaveFile:
	return SaveFile.new(true, true, true, "Goku", "Space", "Space", 0, 0, {
		"Equipment": {}, 
		"Keys": {},
		"Consumable": {}
	})

class SaveFile:
	var tutorial: Tutorial
	var character: String
	var map: String
	var area: String
	var position: Vector2
	var inventory: Dictionary
	
	func _init(start: bool, checkpoint: bool, map_access_point: bool, character: String, map: String, area: String, x: float, y: float, inventory: Dictionary):
		self.tutorial = Tutorial.new(start, checkpoint, map_access_point)
		self.character = character
		self.map = map
		self.area = area
		self.position = Vector2(x, y)
		self.inventory = inventory
		
class Tutorial:
	var start: bool
	var checkpoint: bool
	var map_access_point: bool
	
	func _init(start: bool, checkpoint: bool, map_access_point: bool):
		self.start = start
		self.checkpoint = checkpoint
		self.map_access_point = map_access_point
		
#region maps
static func get_areas() ->  Dictionary:
	return {
		"Space": {
			"Space":{
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"East District 439": {
			"East District 439" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Grandpa Gohan's House": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Kitchen": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Living Room": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Gohan's Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Goku's Room": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Cave":{
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Ravine": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Eastern Forest 1": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [true],
				"Npcs": []
			},
			"Eastern Forest 2": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Eastern Forest 3": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"Master Roshi's Island": {
			"Kame House" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"First Floor": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Second Floor": {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"Northern Wilderness": {
			"Raditz's Landing Site" : {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Mountains" : {
				"Event Occurring": true,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Northern Wilderness 1" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"West City": {
			"Center": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"Kami's Lookout": {
			"Kami's Lookout" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"First Floor" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Throne Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Holy Water Room" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Second Floor" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Roof" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			},
			"Bedroom" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"Other World": {
			"North Kai's Planet" : {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [],
				"Npcs": []
			}
		},
		"WorldMap": {
			"0": {"unlocked" : true, "goal": true},
			"1": {"unlocked" : false, "goal": false},
			"2": {"unlocked" : false, "goal": false},
			"3": {"unlocked" : true, "goal": false},
			"4": {"unlocked" : true, "goal": false},
		}
	}
#endregion maps

class Map:
	var actual_event: int
	var is_event_occurring: bool
	var items: Array
	var npcs: Array

	func _init(actual_event: int, is_event_occurring: bool, items: Array, npcs: Array):
		self.actual_event = actual_event
		self.is_event_occurring = is_event_occurring
		self.items = items
		self.npcs = npcs

class MissionData
	var items: int,
	var npcs: Array

	func _init(items: int, npcs: Array):
		self.items = items
		self.npcs = npcs
		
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
	
	func _init(available: bool, sprite: String, level: int, max_health: int, health: int, max_energy: int, energy: int, attack: int, power: int, endurance: int, exp_next_level: int, experience: int, exp_incrase):
		self.available = available
		self.sprite = sprite
		self.stats = PlayerStats.new(level, max_health, health, max_energy, energy, attack, power, endurance, exp_next_level, experience, exp_incrase) 

class PlayerStats:
	var level: int
	var max_health: int
	var health: int
	var max_energy: int
	var energy: int
	var attack: int
	var power: int
	var endurance: int
	var exp_next_level: int
	var experience: int
	var exp_incrase: int

	func _init(level: int, max_health: int, health: int, max_energy: int, energy: int, attack: int, power: int, endurance: int, exp_next_level: int, experience: int, exp_incrase):
		self.level = level 
		self.max_health = max_health 
		self.health = health 
		self.max_energy = max_energy 
		self.energy = energy 
		self.attack = attack 
		self.power = power 
		self.endurance = endurance 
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
	

