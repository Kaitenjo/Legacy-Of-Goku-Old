class_name NpcData

var name: String
var position: Vector2
var path: Array
var dialogues: Dictionary
var type: String  
var random_walk: bool
var mission: Mission
var exists_left_animation: bool
var animate_scouter: bool

func _init(name: String, position: Vector2, dialogues: Dictionary, path: Array = [], type: String = "Ally", random_walk: bool = false, mission = null, exists_left_animation: bool = false, animate_scouter: bool = true) -> void:
	self.name = name
	self.position = position
	self.path = path
	self.dialogues = dialogues
	self.type = type
	self.random_walk = random_walk
	self.mission = mission
	self.exists_left_animation = exists_left_animation
	self.animate_scouter = animate_scouter

	
