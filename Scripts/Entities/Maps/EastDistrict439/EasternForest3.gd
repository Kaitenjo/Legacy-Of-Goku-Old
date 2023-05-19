extends BaseMap

func _init() -> void:
	zone = "Eastern Forest"
	map_name = "Eastern Forest 3"
	music_path = "EastDistrict439"
	limit_left = -10000
	limit_right = 100
	limit_top = -100
	limit_bottom = 10000
	events = [
		CutsceneEvent.new(
			funcref(self, "gohan_attacked_cutscene"),
			CutsceneEvent.CutsceneEndInfo.new("ending", true, false, zone, map_name, Vector2(-450, 211.5), Direction.Directions.LEFT),
			CutsceneEvent.CutsceneInfo.new("entering", true, false)
			),
		BossfightEvent.new(funcref(self, "bossfight"), "T-Rex", Vector2(-565, 214), 1,  70, funcref(self, "post_bossfight")),
		CutsceneEvent.new(
			funcref(self, "gohan_saved"),
			CutsceneEvent.CutsceneEndInfo.new("continue", false, true, "Northern Wilderness", "Mountains"),
			CutsceneEvent.CutsceneInfo.new("playing", true, true)
			)
	]

func gohan_attacked_cutscene() -> void:
	AudioManager.play_music("VegetaSSJ")
	
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", Vector2(105, 100), "Goku"))
	$YSort/Goku.play_animation("Walk Right", true)
	
	add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2(80, 100) + Vector2(-250, 0), [limit_left, limit_right, limit_bottom, limit_top]))
	Events.emit_signal("show")
	Events.emit_signal("show_zone")
	
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2($YSort/Goku.position.x - 35, $YSort/Goku.position.y), 0.8, "Walk Right", true)], "Level Up", false), "completed")
	yield($YSort/Goku/Sprite, "animation_finished")
	
	$YSort.add_child(cutscene_characters_scene.instance().init("T-Rex", Vector2(-500, 214), "TRex"))
	$YSort/TRex.play_animation("Stand Right", true)

	$YSort.add_child(cutscene_characters_scene.instance().init("Gohan/Kid", Vector2(-625, 214), "Gohan"))
	$YSort/Gohan.play_animation("Stand Right")
	
	yield($Camera.move([[Vector2(-465, 210), 2]]), "completed")
	
	yield(open_dialogue([Utility.load_icon_texture("Gohan/KidScared"), ["GOHAN: Help, please, somebody help me"], "Ally", true, "Cutscene"], 0), "completed")
	yield($YSort/TRex.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2($YSort/Gohan.position.x + 60, 214), 1, "Walk Right", true)], "Stand Right", true), "completed")
	
	var goku_icon: Texture = Utility.load_icon_texture("Goku/Serious")
	yield(open_dialogue([goku_icon, ["GOKU: Ehy, you. STOP"], "Player", false, "Cutscene"], 0), "completed")
	
	yield($YSort/Goku.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-100, 100),  0, "Stand Right", true),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-425, 100),  2, "Run Right", true),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-450, $YSort/TRex.position.y),  1.25, "Walk Down", false)
		], "Cutscene Stand Right", true), "completed")
	

	$YSort/TRex.play_animation("Stand Right", false)
	$YSort/Gohan.play_animation("Stand Right", false)
	
	yield(open_dialogue([Utility.load_icon_texture("Gohan/Kid"), ["Daddy"], "Ally", true, "Cutscene"], 0.5), "completed")
	yield(open_dialogue([goku_icon, ["Gohan, Run. I take care of him"], "Player", false, "Cutscene"], 0.5), "completed")
	yield($YSort/Gohan.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-630, 265),  0.5, "Walk Down", false),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-775, 265),  1, "Walk Right", true)
		], "Stand Right", false), "completed")
		
	$YSort/Gohan.set_z_index(2)
	$YSort/Gohan.position = Vector2(-825, 160)
	yield($Camera.move([[$YSort/Goku.position, 1]]), "completed") 

	yield(open_dialogue([goku_icon, ["I'll beat you down"], "Player", false, "Cutscene"], 0.5), "completed")
	
	yield($Camera.zoom_in(), "completed")
	Events.emit_signal("update_map_data", {
		"East District 439": {
			"Eastern Forest 3": {
				"Actual Event": 1, 
				"Event Occurring": true
				}
			}
		})
	$Camera.queue_free()
	$YSort/Goku.queue_free()
	$YSort/TRex.queue_free()

func bossfight(boss_data: EnemyData) -> void:
	yield(Utility.pause(0), "completed")
	music_path = "VegetaSSJ"
	$Gate1/CollisionShape2D.disabled = true
	load_enemies([boss_data])
	
func post_bossfight() -> void:
	yield(Utility.pause(0.5), "completed")
	Events.emit_signal("update_map_data", {
		"East District 439": {
			"Eastern Forest 3": {
				"Actual Event": 2, "Event Occurring": true}
		}
	})
	Events.emit_signal("start_cutscene_post_event", events[2])
	
func gohan_saved() -> void:
	$YSort.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2(-500, 248)))
	
	AudioManager.play_music("EastDistrict439")
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)

	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", $YSort/Camera.position, "Goku"))
	$YSort/Goku.play_animation("Cutscene Stand Up")
	
	yield(Utility.pause(0.5), "completed")
	Events.emit_signal("show")
	Events.emit_signal("remove_player")
	
	yield($YSort/Gohan.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-700, 265), 0, "Walk Right"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-540, 265),  2.5, "Walk Right")
		], "Stand Right"), "completed")

	yield(open_dialogue([Utility.load_icon_texture("Gohan/Kid"), ["GOHAN: Dad! You saved me"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Gohan.position + Vector2(30, 0),  0.5, "Walk Right", true)], "Cutscene Stand Right", true), "completed")
	yield(open_dialogue( [Utility.load_icon_texture("Goku/Classic"), ["GOKU: Of course. Chichi would have killed me if something happened to you", "Now let's go home Gohan!"], "Player", false, "Cutscene"], 0.25), "completed")	

	Events.emit_signal("update_map_data", {
		"East District 439": {
			"Eastern Forest 3": {
				"Actual Event": 3, 
				"Event Occurring": false
				}, 
			"East District 439": {
				"Actual Event": 1, 
				"Event Occurring": false
				}, 
			"Kitchen": {
				"Actual Event": 0, 
				"Event Occurring": true
				}
			}
		})

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Eastern Forest 2", Vector2(-360, 1270) + Vector2(0, body.position.y - $Gate1.position.y), Direction.Directions.RIGHT, null)
