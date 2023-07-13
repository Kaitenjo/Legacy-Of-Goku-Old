class_name NpcData

var name: String
var position: Vector2
var path: Array
var dialogues: Dictionary
var type: String  
var random_walk: bool
var mission: Mission

func _init(name: String, position: Vector2, dialogues: Dictionary, path: Array = [], type: String = "Ally", random_walk: bool = false, mission = null) -> void:
	self.name = name
	self.position = position
	self.path = path
	self.dialogues = dialogues
	self.type = type
	self.random_walk = random_walk
	self.mission = mission

	
