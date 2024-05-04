extends Node

#REGION FILES
const CHARACTERS: String = "user://characters/"
const MAPS: String = "user://maps/"
const LOCAL: String = "user://local/"
const LOCAL_MAPS: String = "user://local/maps/"
const LOCAL_CHARACTERS: String = "user://local/characters/"
const SAVE: String = "user://save"
const CHARACTERS_UNLOCKED: String = "unlocked"
const WORLD_MAP_FILE: String = "WorldMap"
const SETTINGS: String = "user://settings"
const UPDATE: String = "user://Updates"
const SAVE_EXTENTION: String = ".save"
const CONFIG_EXTENTION: String = ".cfg"
const UPDATE_EXTENTION: String = ".txt"
const WAV_EXTENTION: String = ".wav"
#END REGION FILES

#REGION SCENES
const ROOT: String = "res://Scenes/Control/Root.tscn"
const ENTITIES_FOLDER = "res://Scenes/Entities/"
const GHOST_ATTACK: String = ENTITIES_FOLDER + "Abilities/Ghost.tscn"
const KAMEHAMEHA: String = ENTITIES_FOLDER + "Abilities/Kamehameha.tscn"
const SPECIAL_BEAM_CANNON: String = ENTITIES_FOLDER + "Abilities/SpecialBeamCannon.tscn"
const FINAL_FLASH: String = ENTITIES_FOLDER + "Abilities/FinalFlash.tscn"
const KI_BLAST: String = ENTITIES_FOLDER + "Abilities/KiBlast.tscn"
const SHIELD: String = ENTITIES_FOLDER + "Abilities/Shield.tscn"
const CUTSCENE_CAMERA = ENTITIES_FOLDER + "Maps/DynamicCameraCutScenes.tscn"
const CUTSCENE_CHARACTERS = ENTITIES_FOLDER + "BaseCharacterCutScene.tscn"
const ENEMY = ENTITIES_FOLDER + "BaseEnemy.tscn"
const NPC = ENTITIES_FOLDER + "BaseNpc.tscn"
const ITEM = ENTITIES_FOLDER + "Item.tscn"
const MAPS_FOLDER: String = ENTITIES_FOLDER + "Maps/"
const WORLD_MAP: String = MAPS_FOLDER + "WorldMap/WorldMap.tscn"
const PLAYER: String = ENTITIES_FOLDER + "BasePlayer.tscn"
const ROCK_DROPS: String = ENTITIES_FOLDER + "Rocks/"
const SPRITES: String = ENTITIES_FOLDER + "Sprites/"
const ATTACK_BALL: String = SPRITES + "AttackBall.tscn"
const EXPLOSION: String = SPRITES + "ExplosionEffect.tscn"
const SPRITE_WORLD_MAP_FOLDER: String = SPRITES + "WorldMap/"
const TELEPORT_COLLISION: String = ENTITIES_FOLDER + "TeleportCollision.tscn"
const DUMMY_COLLISION: String = ENTITIES_FOLDER + "DummyCollision.tscn"

const INTERFACE_FOLDER = "res://Scenes/Interface/"
const CHANGE_CHARACTER_BUTTON: String = INTERFACE_FOLDER + "ChangeCharacterButton.tscn"
const CHANGE_CHARACTER: String = INTERFACE_FOLDER + "ChangeCharacterScreen.tscn"
const DIALOGUE_BOX: String = INTERFACE_FOLDER + "CharactersDialogueBox.tscn"
const CHECKPOINT_MENU: String = INTERFACE_FOLDER + "CheckPointOptions.tscn"
const DAMAGE_LABEL: String = INTERFACE_FOLDER + "DamageLabel.tscn"
const SMALL_BAR: String = INTERFACE_FOLDER + "SmallBar.tscn"
const ENTITY_SCOUTER: String = INTERFACE_FOLDER + "Menu/EntityScouter.tscn"
const MENU_FOLDER: String = INTERFACE_FOLDER + "Menu/"
const MENU: String = MENU_FOLDER + "BaseMenu.tscn"
const ITEM_INVENTORY: String = MENU_FOLDER + "ItemInventory.tscn"
const SCOUTER: String = MENU_FOLDER + "Scouter.tscn"
const NAME_ZONE: String = INTERFACE_FOLDER + "NameZone.tscn"
const NARRATOR_DIALOGUE_BOX: String = INTERFACE_FOLDER + "NarratorDialogueBox.tscn"
const TITLESCREEN: String = INTERFACE_FOLDER + "TitleScreen.tscn"
const KEY_TO_SCENE: Dictionary = {
	"Space": { 
		"Folder": "Space/",
		"Space": "RaditzTravel"
	},
	"East District 439": {
		"Folder": "EastDistrict439/",
		"East District 439": "EastDistrict439",
		"Grandpa Gohan's House": "GohanHouse",
		"Kitchen": "Kitchen",
		"Living Room": "LivingRoom",
		"Goku's Room": "Goku's Room",
		"Gohan's Room": "Gohan's Room",
		"Cave": "Cave",
		"Ravine": "Ravine",
		"Eastern Forest 1": "EasternForest1",
		"Eastern Forest 2": "EasternForest2",
		"Eastern Forest 3": "EasternForest3"
	},
	"Master Roshi's Island": {
		"Folder": "KameHouse/",
		"Kame House": "KameHouse",
		"First Floor": "FirstFloor",
		"Second Floor": "SecondFloor"
	},
	"Northern Wilderness": {
		"Folder": "NorthernWilderness/",
		"Raditz's Landing Site": "RaditzArena",
		"Mountains": "Mountains",
		"Northern Wilderness 1": "NorthernWilderness 1"
	},
	"West City": {
		"Folder": "WestCity/",
		"Center": "Center"
	},
	"Kami's Lookout": {
		"Folder": "Kami'sLookout/",
		"Kami's Lookout": "Kami'sLookout",
		"First Floor": "FirstFloor",
		"Second Floor": "SecondFloor",
		"Throne Room": "ThroneRoom",
		"Holy Water Room": "HolyWaterRoom",
		"Korin's Tower": "Korin'sTower",
		"Bedroom": "Bedroom"
	},
	"Other World": {
		"Folder": "OtherWorld/",
		"North Kai's Planet": "NorthKai'sPlanet",
	}
}

#REGION SCRIPTS
const ATTACK_AREA_SCRIPT: String = "res://Scripts/Entities/Abilities/AttackArea.gd"
const CHARACTERS_SCRIPTS: String = "res://Scripts/Entities/Characters/"
const ENEMIES_SCRIPTS: String = "res://Scripts/Entities/Enemies/Ai/"
const ENEMIES_STATES: String = "res://Scripts/Entities/Enemies/States/ActualStates/Specifics/"
const PLAYER_STATES: String = "res://Scripts/Entities/Player/States/"

#REGION ASSETS
const COMBACT_AUDIOS: String = "res://Audios/Combact/"
const ENVIRONMENT_AUDIOS: String = "res://Audios/Environment/"
const INTERFACE_AUDIOS: String = "res://Audios/Interface/"
const MUSIC: String = "res://Audios/Maps/"

const ITEMS_TEXTURES: String = "res://Textures/Items/"
const ENEMIES_TEXTURES: String = "res://Textures/Enemies/"
const PNG_PATH: String = "/Movement/Stand/Down"
const DIALOGUE_TEXTURES: String = "res://Textures/Gui/Dialogue/"
const ICON_TEXTURES: String = DIALOGUE_TEXTURES + "Icons/"
const KEY_LABEL_TEXTURES: String = DIALOGUE_TEXTURES + "Key"
const ABILITIES_TEXTURES: String = "res://Textures/Abilities/"
const MAKANKOSAPPO_TEXTURE: String = ABILITIES_TEXTURES + "Makankosappo/Horizontal.png"
const FINAL_FLASH_1: String = ABILITIES_TEXTURES + "Final Flash/Body 1.png"
const FINAL_FLASH_2: String = ABILITIES_TEXTURES + "Final Flash/Body 2.png"
const FINAL_FLASH_3: String = ABILITIES_TEXTURES + "Final Flash/Body 3.png"
const PLAYER_GUI_TEXTURES: String = "res://Textures/Gui/Player/Log"
const ENEMY_GUI_TEXTURES: String = "res://Textures/Gui/Enemy/Log"
const ABILITY_ICONS_TEXTURES: String = "res://Textures/Gui/Player/AbilityIcons/"
const CHARACTERS_TEXTURES: String = "res://Textures/Characters/"
const GHOST_ICON: String = "/Attack/BaseAttack/Right/Front 3.png"
const PUNCH_ICON: String = "/Attack/BaseAttack/Right/Back 2.png"
const FAST_ICON: String = "/Movement/Teleport/Right/3.png"
const DEFENSE_ICON: String = "/Movement/Defense/Right.png"
const SHADER: String = "res://Resources/Shader"

