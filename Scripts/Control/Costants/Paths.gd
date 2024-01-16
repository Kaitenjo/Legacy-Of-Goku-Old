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
#END REGION FILES

#REGION SCENES
const ROOT: String = "res://Scenes/Control/Root.tscn"
const GHOST_ATTACK: String = "res://Scenes/Entities/Abilities/Ghost.tscn"
const KAMEHAMEHA: String = "res://Scenes/Entities/Abilities/Kamehameha.tscn"
const SPECIAL_BEAM_CANNON: String = "res://Scenes/Entities/Abilities/SpecialBeamCannon.tscn"
const FINAL_FLASH: String = "res://Scenes/Entities/Abilities/FinalFlash.tscn"
const KI_BLAST: String = "res://Scenes/Entities/Abilities/KiBlast.tscn"
const CUTSCENE_CAMERA = "res://Scenes/Entities/Maps/DynamicCameraCutScenes.tscn"
const CUTSCENE_CHARACTERS = "res://Scenes/Entities/BaseCharacterCutScene.tscn"
const ENEMY = "res://Scenes/Entities/BaseEnemy.tscn"
const NPC = "res://Scenes/Entities/BaseNpc.tscn"
const ITEM = "res://Scenes/Entities/Item.tscn"
const MAPS_FOLDER: String = "res://Scenes/Entities/Maps/"
const WORLD_MAP: String = MAPS_FOLDER + "WorldMap/WorldMap.tscn"
const PLAYER: String = "res://Scenes/Entities/BasePlayer.tscn"
const ROCK_DROPS: String = "res://Scenes/Entities/Rocks/"
const SPRITES: String = "res://Scenes/Entities/Sprites/"
const ATTACK_BALL: String = SPRITES + "AttackBall.tscn"
const EXPLOSION: String = SPRITES + "ExplosionEffect.tscn"
const SPRITE_WORLD_MAP_FOLDER: String = SPRITES + "WorldMap/"
const TELEPORT_COLLISION: String = "res://Scenes/Entities/TeleportCollision.tscn"
const DUMMY_COLLISION: String = "res://Scenes/Entities/DummyCollision.tscn"
const CHANGE_CHARACTER_BUTTON: String = "res://Scenes/Interface/ChangeCharacterButton.tscn"
const CHANGE_CHARACTER: String = "res://Scenes/Interface/ChangeCharacterScreen.tscn"
const DIALOGUE_BOX: String = "res://Scenes/Interface/CharactersDialogueBox.tscn"
const CHECKPOINT_MENU: String = "res://Scenes/Interface/CheckPointOptions.tscn"
const DAMAGE_LABEL: String = "res://Scenes/Interface/DamageLabel.tscn"
const ENEMY_LIFE_BAR: String = "res://Scenes/Interface/EnemyLifeBar.tscn"
const ENTITY_SCOUTER: String = "res://Scenes/Interface/Menu/EntityScouter.tscn"
const MENU_FOLDER: String = "res://Scenes/Interface/Menu/"
const MENU: String = MENU_FOLDER + "BaseMenu.tscn"
const ITEM_INVENTORY: String = MENU_FOLDER + "ItemInventory.tscn"
const SCOUTER: String = MENU_FOLDER + "Scouter.tscn"
const NAME_ZONE: String = "res://Scenes/Interface/NameZone.tscn"
const NARRATOR_DIALOGUE_BOX: String = "res://Scenes/Interface/NarratorDialogueBox.tscn"
const TITLESCREEN: String = "res://Scenes/Interface/TitleScreen.tscn"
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
		"Roof": "Roof",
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

const SHADER: String = "res://Resources/Shader"

