extends Node
class_name Info

static func get_new_game_data() ->  Dictionary:
	return {
		"Tutorial": {
			"Start": true,
			"CheckPoint": true,
			"MapAccessPoint": true,
		},
		"Character": "Goku",
		"Map" : "East District 439",
		"Area": "East District 439",
		"X": 0,
		"Y": 0,
		"Inventory": {
			"Equipment": {}, 
			"Keys": {},
			"Consumable": {}
		}
	}

#region maps
static func get_areas() ->  Dictionary:
	return {
		"Space": {
			"Space":{
				"Event Occurring": true,
				"Actual Event": 0
			}
		},
		"East District 439": {
			"East District 439" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Grandpa Gohan's House": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Kitchen": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Living Room": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Gohan's Room" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Goku's Room": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Cave":{
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Ravine": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Eastern Forest 1": {
				"Event Occurring": false,
				"Actual Event": 0,
				"Items": [true]
			},
			"Eastern Forest 2": {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Eastern Forest 3": {
				"Event Occurring": true,
				"Actual Event": 0
			}
		},
		"Master Roshi's Island": {
			"Kame House" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"First Floor": {
				"Event Occurring": true,
				"Actual Event": 0
			},
			"Second Floor": {
				"Event Occurring": true,
				"Actual Event": 0
			}
		},
		"Northern Wilderness": {
			"Raditz's Landing Site" : {
				"Event Occurring": true,
				"Actual Event": 0
			},
			"Mountains" : {
				"Event Occurring": true,
				"Actual Event": 0
			},
			"Northern Wilderness 1" : {
				"Event Occurring": false,
				"Actual Event": 0
			}
		},
		"Kami's Lookout": {
			"Kami's Lookout" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"First Floor" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Throne Room" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Holy Water Room" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Second Floor" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Roof" : {
				"Event Occurring": false,
				"Actual Event": 0
			},
			"Bedroom" : {
				"Event Occurring": false,
				"Actual Event": 0
			}
		},
		"Other World": {
			"North Kai's Planet" : {
				"Event Occurring": false,
				"Actual Event": 0
			}
		},
		"WorldMap": {
			"0": {"unlocked" : true, "goal": true},
			"1": {"unlocked" : false, "goal": false},
			"2": {"unlocked" : false, "goal": false},
			"3": {"unlocked" : true, "goal": false}
		}
	}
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
				"Actual Health" : 20,
				"Max Energy": 30,
				"Actual Energy": 30,
				"Attack": 5,
				"Power" : 2,
				"Endurance": 7,
				"Exp Next Level": 50,
				"Actual Exp": 0,
				"Exp Increase": 50
			}
		},
		"Piccolo": {
			"Available" : true,
			"Sprite" : "Classic",
			"Statistics" : {
				"Level" : 1,
				"Max Health": 40,
				"Actual Health" : 40,
				"Max Energy": 50,
				"Actual Energy": 50,
				"Attack": 3,
				"Power" : 3,
				"Endurance": 3,
				"Exp Next Level": 20,
				"Actual Exp": 10,
				"Exp Increase": 30
			}
		},
		"Vegeta": {
			"Available" : true,
			"Sprite" : "Android",
			"Statistics" : {
				"Level" : 1,
				"Max Health": 40,
				"Actual Health" : 40,
				"Max Energy": 50,
				"Actual Energy": 50,
				"Attack": 3,
				"Power" : 3,
				"Endurance": 3,
				"Exp Next Level": 20,
				"Actual Exp": 10,
				"Exp Increase": 30
			}
		}
	}

static func get_characters_unlocked() -> Dictionary:
	return {
		"Goku": true,
		"Piccolo": false,
		"Vegeta": true
	}
#endregion characters

static func get_items() -> Dictionary: 
	return {
		"Equipment": {},
		"Keys": {
			"Porn Magazine #1":{
				"Icon": "PornMagazine1",
				"Description Icon" : "PornMagazine1",
				"Description" : "Whoa, this one has quite a cover!",
				"Sound Path" : "ObtainedItem1"
			},
			"Porn Magazine #2":{
				"Icon": "PornMagazine2",
				"Description Icon" : "PornMagazine2",
				"Description" : "What an interesting magazine...",
				"Sound Path" : "ObtainedItem1"
			},
			"Porn Magazine #3":{
				"Icon": "PornMagazine3",
				"Description Icon" : "PornMagazine3",
				"Description" : "You better keep Gohan from seeing this magazine!",
				"Sound Path" : "ObtainedItem1"
			}
		},
		"Consumable": {
			"Senzu Bean" : {
				"Icon": "Senzu",
				"Description Icon" : "Large Senzu",
				"Description" : "A magic bean donated by Karin. It restores all your life and energy",
				"Sound Path" : "ObtainedItem1",
				"Bonus Stats":{
					"Actual Health": 9223372036854775807,
					"Actual Energy": 9223372036854775807
				}
			}
		}
	}

static func get_enemy_stats() -> Dictionary:
	return {
		"Snake":  {
			'Actual Health' : 30,
			'Max Health' : 30,
			'Attack' : 3,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 20,
			'Endurance': 10
		},
		"Wolf": {
			'Actual Health' : 50,
			'Max Health' : 50,
			'Attack' : 1,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 15,
			'Endurance': 10
		},
		"Eagle": {
			'Actual Health' : 30,
			'Max Health' : 30,
			'Attack' : 5,
			'Knockback' : 30,
			'Duration' : 0.65,
			'Experience' : 30,
			'Endurance': 10
		},
		"Tigerman": {
			'Actual Health' : 100,
			'Max Health' : 100,
			'Attack' : 5,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 30,
			'Endurance': 10
		},
		"T-Rex": {
			'Actual Health' : 250,
			'Max Health' : 250,
			'Attack' : 5,
			'Knockback' : 30,
			'Duration' : 0.8,
			'Experience' : 200,
			'Endurance': 10
		},
		"Raditz": {
			'Actual Health' : 20,
			'Max Health' : 20,
			'Attack' : 5,
			'Power' : 5,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 1000,
			'Endurance': 10
		},
		"Nappa": {
			'Actual Health' : 1000,
			'Max Health' : 1000,
			'Attack' : 5,
			'Power' : 5,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 1000,
			'Endurance': 10
		},
		"Burter": {
			'Actual Health' : 1000,
			'Max Health' : 1000,
			'Attack' : 0,
			'Power' : 0,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 1000,
			'Endurance': 10
		},
		"Recoome": {
			'Actual Health' : 1000,
			'Max Health' : 1000,
			'Attack' : 0,
			'Power' : 0,
			'Knockback' : 20,
			'Duration' : 0.65,
			'Experience' : 1000,
			'Endurance': 10
		}
	
	}

static func get_enemy_collision() -> Dictionary:
	return {
		"Snake": {
			"Sight": {
				"Shape": true,
				"Position": Vector2(-28, 0),
				"Extents": Vector2(30, 30)
			},
			"Check": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-6.5, 17), Vector2(-6.5, -17), Vector2(-14, -14), Vector2(-14, 14)]
			},
			"BaseAttack": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-6.5, 17), Vector2(-6.5, -17), Vector2(-14, -14), Vector2(-14, 14)],
				"Disabled": true
			},
			"HorizontalHitBox": {
				"Shape": true,
				"Position": Vector2(0, 3),
				"Extents": Vector2(16, 6.5)
			},
			"VerticalHitBox": {
				"Shape": true,
				"Position": Vector2(-0.5, -2),
				"Extents": Vector2(4.5, 15)
			},
			"HorizontalCollision": {
				"Shape": true,
				"Position": Vector2(-0.5, 8.5),
				"Extents": Vector2(14, 1)
			},
			"VerticalCollision": {
				"Shape": true,
				"Position": Vector2(-0.5, -2),
				"Extents": Vector2(3, 13)
			}
		},
		"Wolf": {
			"Sight": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2.ZERO, Vector2(-75, 65), Vector2(-75, -65)]
			},
			"Check": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-8.5, 14), Vector2(-8.5, -17), Vector2(-16.5, -12), Vector2(-16.5, 11)]
			},
			"BaseAttack": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-8.5, 14), Vector2(-8.5, -17), Vector2(-16.5, -12), Vector2(-16.5, 11)],
				"Disabled": true
			},
			"HorizontalHitBox": {
				"Shape": true,
				"Position": Vector2(0, 3),
				"Extents": Vector2(16, 6.5)
			},
			"VerticalHitBox": {
				"Shape": true,
				"Position": Vector2(-0.5, -2),
				"Extents": Vector2(4.5, 15)
			},
			"HorizontalCollision": {
				"Shape": true, 
				"Position": Vector2(0, 10),
				"Extents": Vector2(15, 4)
			},
			"VerticalCollision": {
				"Shape": true,
				"Position": Vector2(0, 2),
				"Extents": Vector2(8, 14)
			}
		},
		"Tigerman": {
			"Sight": {
				"Shape": true,
				"Position": Vector2.ZERO,
				"Extents": Vector2(40, 43)
			},
			"Check": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-6.5, -15), Vector2(-6.5, -15), Vector2(-15, -14), Vector2(-15, 14)]
			},
			"BaseAttack": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-6.5, -15), Vector2(-6.5, -15), Vector2(-15, -14), Vector2(-15, 14)],
				"Disabled": true
			},
			"HorizontalHitBox": {
				"Shape": true,
				"Position": Vector2(0, -2),
				"Extents": Vector2(10, 17)
			},
			"VerticalHitBox": {
				"Shape": true,
				"Position": Vector2(0, 1),
				"Extents": Vector2(10, 17)
			},
			"HorizontalCollision": {
				"Shape": true,
				"Position": Vector2(0, 12),
				"Extents": Vector2(7.5, 2.8)
			},
			"VerticalCollision": {
				"Shape": true,
				"Position": Vector2(0, 12),
				"Extents": Vector2(7.5, 2.8)
			}
		},
		"Eagle": {
			"Sight": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-11, -40), Vector2(-160, -160), Vector2(-160, 160), Vector2(-11, 40)]
			},
			"Check": {
				"Shape": false,
				"Position": Vector2.ZERO,
				"Polygon": [Vector2(-20, -40), Vector2(-140, -100), Vector2(-140, 100), Vector2(-20, 40)]
			},
			"BaseAttack": {
				"Shape": true,
				"Position": Vector2.ZERO,
				"Extents": Vector2(14.5, 13),
				"Disabled": true
			},
			"HorizontalHitBox": {
				"Shape": true,
				"Position": Vector2(0, -2),
				"Extents": Vector2(12.5, 13)
			},
			"VerticalHitBox": {
				"Shape": true,
				"Position": Vector2(0, 1),
				"Extents": Vector2(15.5, 11)
			},
			"HorizontalCollision": {
				"Shape": true, 
				"Position": Vector2(0, 10),
				"Extents": Vector2(15, 4)
			},
			"VerticalCollision": {
				"Shape": true,
				"Position": Vector2(0, 2),
				"Extents": Vector2(8, 14)
			}
		},
		"T-Rex": {
			"Sight": {
				"Shape": true,
				"Position": Vector2(0, 28),
				"Extents": Vector2(23.5, 28.5)
			},
			"Check": {
				"Shape": true,
				"Position": Vector2(-20, 5),
				"Extents": Vector2(5, 20)
			},
			"BaseAttack": {
				"Shape": true,
				"Position": Vector2(-20, 5),
				"Extents": Vector2(5, 20)
			},
			"HorizontalHitBox": {
				"Shape": true,
				"Position": Vector2(),
				"Extents": Vector2(29, 29)
			},
			"VerticalHitBox": {
				"Shape": true,
				"Position": Vector2(-0.5, 0.5),
				"Extents": Vector2(30.5, 29.5)
			},
			"HorizontalCollision": {
				"Shape": true,
				"Position": Vector2(0, 13),
				"Extents": Vector2(20, 6)
			},
			"VerticalCollision": {
				"Shape": true,
				"Position": Vector2(0.5, 13),
				"Extents": Vector2(27, 5)
			},
	#		"CheckCharge": {
	#			"Shape": true,
	#			"Position": Vector2(-60, -10),
	#			"Extents": Vector2(60, 60)
	#		},
	#		"ChargeCollision": {
	#			"Shape": true,
	#			"Position": Vector2(-20, 5),
	#			"Extents": Vector2(6, 14)
	#		},
	#		"HitBoxCharge": {
	#			"Shape": true,
	#			"Position": Vector2(0, 5),
	#			"Extents": Vector2(30, 30)
	#		}
		}
	}

static func get_enemy_states() -> Dictionary:
	return {
		"Eagle": [
			{ 
				"manager": "CombactManager",
				"state": "BaseAttack",
				"type": "Script",
				"animation": "Attack"
			},
			{ 
				"manager": "PathManager",
				"state": "Idle",
				"type": "Animation",
				"animation": "Walk"
			},
			{ 
				"manager": "CombactManager",
				"state": "Idle",
				"type": "Animation",
				"animation": "Walk"
			},
		]
	}

static func get_computer_data() -> Dictionary:
	return {
		"Snake": {
			"Icon": false,
			"Description" : ""
		},
		"Wolf": {
			"Icon": false,
			"Description" : ""
		},
		"Eagle": {
			"Icon": false,
			"Description" : ""
		},
		"Tigerman": {
			"Icon": false,
			"Description" : ""
		},
		"T-Rex": {
			"Icon": false,
			"Description" : ""
		},
		"Goku/Classic": {
			"Icon": true,
			"Description": ""
		},
		"Piccolo/Classic": {
			"Icon": true,
			"Description": ""
		},
		"Vegeta/Android": {
			"Icon": true,
			"Description": ""
		},
		"Chichi/Classic": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
		"Turtle/Classic": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
		"Gohan/Kid": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
		"Krilin/Classic": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
		"Bulma/Classic": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
		"MasterRoshi/RaditzSaga": {
			"Icon": true,
			"Description" : "",
			"Actual Health": 0,
			"Attack": 0,
			"Power": 0,
			"Endurance": 0
		},
	}

