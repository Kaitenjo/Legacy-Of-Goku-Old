extends BaseEvent
class_name CutsceneEvent

var start_info: CutsceneInfo
var end_info: CutsceneEndInfo

func _init(function: Object, end_info, start_info = null).(function) -> void:
	self.start_info = start_info
	self.end_info = end_info

func get_start_info() -> CutsceneInfo:
	return start_info
	
func get_end_info() -> CutsceneEndInfo:
	return end_info

#PLAYER_INFO USED ONLY WHEN THE TRIGGER OF THE CUTSCENE IS TYPE "PLAYING"
func exec(player_info = null) -> void:
	yield(function.call_func(player_info), "completed") if player_info else yield(function.call_func(), "completed")

#-----------------------------------------------		
class PlayerInfo:
	var position: Vector2
	var animation: String
	var flip_h: bool
	
	func _init(position, animation, flip_h = false) -> void:
		self.position = position
		self.animation = animation
		self.flip_h = flip_h
	
	func get_position() -> Vector2:
		return position
		
	func get_animation() -> String:
		return animation
		
	func get_flip_h() -> bool:
		return flip_h
		
#-----------------------------------------------		
class CutsceneInfo:
	var type: String = ""
	var is_this_map: bool = true
	var fade_transition: bool = false

	#used only when is_this_map is false
	var new_area: String = ""
	var new_map: String = ""
	
	func _init(type, is_this_map = true, fade_transition = false, new_area = "", new_map = "") -> void:
		self.type = type
		self.is_this_map = is_this_map
		self.fade_transition = fade_transition
		self.new_area = new_area
		self.new_map = new_map
	
	func get_type() -> String:
		return type
	
	func is_this_map() -> bool:
		return is_this_map
	
	func fade_transition() -> bool:
		return fade_transition
		
	func get_new_area() -> String:
		return new_area

	func get_new_map() -> String:
		return new_map
#-----------------------------------------------		
class CutsceneEndInfo extends CutsceneInfo:
	var position: Vector2
	var direction: int
	
	func _init(type, is_this_map = true, fade_transition = false, new_area = "", new_map = "", position = Vector2(), direction = 0).(type, is_this_map, fade_transition, new_area, new_map) -> void:
		self.position = position
		self.direction = direction

	func get_position() -> Vector2:
		return position
	
	func get_direction() -> int:
		return direction
