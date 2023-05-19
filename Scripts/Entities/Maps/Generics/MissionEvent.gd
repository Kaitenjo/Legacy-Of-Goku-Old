extends Object

class_name Mission

var state: String = "Start"
var npc_name: String
var items_required: Dictionary
var mission_dialogues: Dictionary
var rewards: Dictionary
var is_main_event: bool
var post_main_mission: Object


func _init(npc_name: String, items_required: Dictionary, mission_dialogues: Dictionary, rewards: Dictionary, is_main_event: bool, post_main_mission: Object = null):
	self.npc_name = npc_name
	self.items_required = items_required
	self.mission_dialogues = mission_dialogues
	self.rewards = rewards
	self.is_main_event = is_main_event
	self.post_main_mission = post_main_mission

func get_items_required() -> Dictionary:
	return items_required

func get_start_dialogues() -> Array:
	return mission_dialogues.get("Start")
	
func get_progress_dialogues() -> Array:
	return mission_dialogues.get("Progress")
	
func get_completed_dialogues() -> Array:
	return mission_dialogues.get("Completed")
	
func get_rewards() -> Dictionary:
	return rewards

func load_state(state: String) -> void:
	self.state = state
	
func update_state() -> void:
	state = "Progress" if state == "Start" else "Completed"
	Events.emit_signal("update_state_mission", npc_name, state)
	
func get_state() -> String:
	return state
	
func is_main_event() -> bool:
	return is_main_event

func main_mission_completed() -> void:
	post_main_mission.call_func()
