class_name NpcData

var name: String
var position: Vector2
var path: Array = []
var dialogues: Dictionary 
var type: String = "Ally"
var random_walk: bool = false
var mission: Mission
var exists_left_animation: bool = false
var animate_scouter: bool = true

func _init(name: String, position: Vector2, dialogues: Dictionary) -> void:
	self.name = name
	self.position = position
	self.dialogues = dialogues

func path(path: Array) -> NpcData:
	self.path = path
	return self

func type(type: String) -> NpcData:
	self.type = type
	return self

func random_walk() -> NpcData:
	self.random_walk = true
	return self
 
func mission(mission: Mission) -> NpcData:
	self.mission = mission
	return self
 
func exists_left_animation() -> NpcData:
	self.exists_left_animation = true
	return self
 
func no_animate_scouter() -> NpcData:
	self.animate_scouter = false
	return self
 
