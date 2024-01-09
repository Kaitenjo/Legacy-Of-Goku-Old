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
	var data_character = FileManager.load_local_characters_file(character)
	var stats = data_character.get("Statistics")
	$Icon.texture = Utility.load_icon_texture(character + "/" + data_character.get("Sprite"))
	$Name.init(character, 10, "Center")
	$Level.init("LEVEL: " + str(stats.get("Level")))
	$Stats/Hp/Control.init("HP: " + str(stats.get("Health")) + "/" + str(stats.get("Max Health")))
	$Stats/Energy/Control.init("EP: " + str(stats.get("Energy")) + "/" + str(stats.get("Max Energy")))
	$Stats/Strength/Control.init("STR: " + str(stats.get("Attack")))
	$Stats/Power/Control.init("POW: " + str(stats.get("Power")))
	$Stats/Endurance/Control.init("END: " + str(stats.get("Endurance")))
	$Stats/Experience/Control.init("EXP: " + str(stats.get("Exp")) + "/" + str(stats.get("Exp Next Level")))

