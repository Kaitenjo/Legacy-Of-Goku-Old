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
	$Icon.texture = Utility.load_icon_texture(character + "/" + data_character.get("Sprite"))
	$Name.init(character, 10, "Center")
	$Level.init("LEVEL: " + str(data_character["Statistics"]["Level"]))
	$Stats/Hp/Control.init("HP: " + str(data_character["Statistics"]["Actual Health"]) + "/" + str(data_character["Statistics"]["Max Health"]))
	$Stats/Energy/Control.init("EP: " + str(data_character["Statistics"]["Actual Energy"]) + "/" + str(data_character["Statistics"]["Max Energy"]))
	$Stats/Strength/Control.init("STR: " + str(data_character["Statistics"]["Attack"]))
	$Stats/Power/Control.init("POW: " +str(data_character["Statistics"]["Power"]))
	$Stats/Endurance/Control.init("END: " + str(data_character["Statistics"]["Endurance"]))
	$Stats/Experience/Control.init("EXP: " + str(data_character["Statistics"]["Actual Exp"]) + "/" + str(data_character["Statistics"]["Exp Next Level"]))

