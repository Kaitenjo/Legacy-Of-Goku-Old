extends Control

const options: Dictionary = {
	"Previous": "Settings",
	"Next": "Inventory"
}

func _ready():
	disable_input()

func disable_input() -> void:
	set_process_input(false)

func enable_input() -> void:
	set_process_input(true)
	
func init(character: String) -> void:
	Events.emit_signal("ask_player_stats")
	var character_data  = yield(Events, "response_player_stats")
	var sprite = character_data[0]
	var stats = character_data[1]
	$Icon.texture = Utility.load_icon_texture(character + "/" + sprite) 
	$Name.init(character, 10, "Center")
	$Level.init("LEVEL: " + str(stats.level))
	$Stats/Hp/Control.init("HP: " + str(stats.health) + "/" + str(stats.max_health))
	$Stats/Energy/Control.init("EP: " + str(stats.energy) + "/" + str(stats.max_energy))
	$Stats/Strength/Control.init("STR: " + str(stats.attack))
	$Stats/Power/Control.init("POW: " + str(stats.power))
	$Stats/Endurance/Control.init("END: " + str(stats.endurance))
	$Stats/Experience/Control.init("EXP: " + str(stats.experience) + "/" + str(stats.exp_next_level))

