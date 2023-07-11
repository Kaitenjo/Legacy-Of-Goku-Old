
extends BaseMap

func _init() -> void:
	zone = "East District 439"
	map_name = "East District 439"
	music_path = "EastDistrict439"
	limit_left = -1000
	limit_right = 1900
	limit_top = -775
	limit_bottom = 1250
	events = [
		CutsceneEvent.new(
			funcref(self, "gohan_lost_cutscene"),
			CutsceneEvent.CutsceneEndInfo.new("ending", true, false, "East District 439", "East District 439", Vector2(270, 75), Direction.Directions.LEFT)
			), 
		BaseEvent.new(funcref(self, "start_game"))
		]
		
func load_standard_entities() -> void:
	load_enemies([
		EnemyData.new("Snake", Vector2(-186, 627), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-186, 705)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(-186, 627))
		]),
		EnemyData.new("Snake", Vector2(39, 688), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(-113, 636)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(39, 688))
		]),
		EnemyData.new("Wolf", Vector2(35, 860), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-9, 909)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(44, 943)),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(0, 1000)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(-77, 973)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(0, 1000)),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(44, 943)),
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(-9, 909)),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(35, 860)),
		]),
		EnemyData.new("Wolf", Vector2(-165, 895), 35, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(-236, 923)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-186, 997)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(-140,950)), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(-165, 895))
		])
	])

#
#	enemies.append(snake_scene.instance())
#	enemy_round = [Vector2(0.43, -1), 2 , 3.5, Vector2(-0.43, 1), 3 , 3.5]
#	enemies[2].init(Vector2(-469.5, 980.5), en emy_round, 2, "Stand", 35)
#
#	enemies.append(snake_scene.instance())
#	enemy_round = [Vector2(-0.45, -0.7), 2 , 2, Vector2(0.45, 0.7), 3 , 2]
#	enemies[3].init(Vec<tor2(-519.5, 651.5), enemy_round, 2, "Stand", 35)
#
#	enemies.append(snake_scene.instance())
#	enemy_round = [Vector2(-0.9, 0.65), 0 , 3.5 , Vector2(0.9, -0.65), 1 , 3.5]
#	enemies[4].init(Vector2(-693.5, 631.5), enemy_round, 0, "Stand", 35)
#
#	enemies.append(snake_scene.instance())
#	enemy_round = [Vector2(-0.9, 0.75), 0 , 2.15, Vector2(0.9, -0.75), 1 , 2.15]
#	enemies[5].init(Vector2(-725.5, 615.5), enemy_round, 0, "Stand", 35)
#
		
func gohan_lost_cutscene() -> void:
	AudioManager.play_music(music_path)
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2(190, -165)))

	Events.emit_signal("show")
	Events.emit_signal("show_zone")
	
	yield($Camera.move([[Vector2(190, -165), 0.5],[Vector2(190, 105), 3.5]]), "completed")

	yield(open_dialogue([null, ["\n    Meanwhile, in East District 439"], "Narrator", false, "Cutscene"], 0), "completed")
	var chichi_icon: Texture = Utility.load_icon_texture("Chichi/Classic")
	$YSort.add_child(cutscene_characters_scene.instance().init("Chichi/Classic", Vector2(50, 275), "Chichi"))
	$YSort/Chichi.position = Vector2(50, 275)
	yield($YSort/Chichi.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(225, 150), 4.5, "Walk Right"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(225, 150), 0.75, "Stand Right", true),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(225, 150), 0.75, "Stand Right"),
		], "Stand Down"), "completed")

	yield(open_dialogue([chichi_icon, ["CHICHI: Gohaaaaaan, where are you? It's time to come in, Gohaaaaan"], "Ally", true, "Cutscene"], 0), "completed")

	yield($YSort/Chichi.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(225, 75), 1.5, "Walk Up")], "Stand Down"), "completed")

	yield(open_dialogue([chichi_icon, ["Gohaaaan... That kid, where did he go this time?! He will be the death of me."], "Ally", true, "Cutscene"], 0), "completed")

	var goku_icon: Texture = Utility.load_icon_texture("Goku/Classic")
	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", Vector2(290, -117), "Goku"))

	yield($YSort/Goku.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(290, 75), 1.5, "Run Down"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2($YSort/Chichi.position.x + 45, 75),  0.5, "Walk Right", true)
		], "Cutscene Stand Right", true), "completed")

	yield(open_dialogue([goku_icon, ["GOKU: Ehy Chichi, where is Gohan?"], "Player", false, "Cutscene"], 0.25), "completed")
	$YSort/Chichi.play_animation("Stand Right")
	yield(open_dialogue([chichi_icon, ["I don't know, but i think you'll better find him, don't you? You two are supposed to be Master Roshi very soon."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["Where did you last see him?"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([chichi_icon, ["He was playing in the southeast area of the wood."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["I'll go check it out, bye Chichi"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([chichi_icon, ["Thanks Goku, i'm so worried for him. Please be careful."], "Ally", true, "Cutscene"], 0), "completed")


	yield($Camera.move([[$YSort/Goku.position, 0.75]]), "completed")
	yield($Camera.zoom_in(), "completed")

	for entity in [$YSort/Goku, $YSort/Chichi]:
		$YSort.remove_child(entity)
	
	remove_child($Camera)
	Events.emit_signal("update_map_data", {"East District 439": { "East District 439" : {"Actual Event": 1, "Event Occurring": true}}})
	
func start_game() -> void:
	yield(Utility.pause(0), "completed")
	load_npcs([
		NpcData.new("Chichi/Classic", Vector2(225, 75), {"Default" :[["Please, find our Gohan, i'm so worried. He was playing in the southeast area of the wood."]]}, [
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(155, 75)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(125, 120)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(200, 120)), 
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 0, 4),
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(225, 75)), 
		])
	])
	Events.emit_signal("open_interface", "Tutorial", ["Start", ["                Use WASD to Move  \n                 J - > basic attacks\n                      K  -> Ki Blast \n                  L - > Special Ability", "                  Hold Shift - > Run\n       	       Space -> Teleport\n      		    Escape - > Status", "    Combining Teleport, KiBlast and\n        Special attacks + two keys of\n       movement  -> Diagonal abilities\n             - Example:  L + W + D"]])	

func _on_AreaPorta1_body_entered(_body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$YSort/Door1.queue_free()

func _on_AreaPorta2_body_entered(_body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$YSort/Door2.queue_free()
	
func _on_AreaPorta3_body_entered(_body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$YSort/Door3.queue_free()
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Living Room", Vector2(0, 178) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.UP, null)
	
func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Kitchen", Vector2(-10.162, 100.5) + Vector2(body.position.x - $Gate2.position.x, 0), Direction.Directions.UP, null)

func _on_Gate3_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Eastern Forest 1", Vector2(-42.736, 15.006) + Vector2(0, body.position.y - $Gate3.position.y), Direction.Directions.RIGHT, null)

func _on_Gate4_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Cave", Vector2(-21.88, 92.439) + Vector2(body.position.x - $Gate4.position.x, 0), Direction.Directions.UP, null)

func _on_Gate5_body_entered(body):
	Events.emit_signal("change_map", "Grandpa Gohan's House", Vector2(body.position.x - $Gate5.position.x, 60.25), Direction.Directions.UP, null)
