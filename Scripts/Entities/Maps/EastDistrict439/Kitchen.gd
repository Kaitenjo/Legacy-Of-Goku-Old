extends BaseMap

func _init() -> void:
	zone = "Goku and chichi's Home"
	map_name = "Kitchen"
	music_path = "Goku'sHouse"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000
	events = [
		CutsceneEvent.new(
			funcref(self, "gohan_return_home"),
			CutsceneEvent.CutsceneEndInfo.new("ending", true, false, "East District 439", "Kitchen", Vector2(-90, 0), Direction.Directions.UP)
			), 
		BaseEvent.new(funcref(self, "chichi_walking")),
		]

func gohan_return_home() -> void:
	AudioManager.play_music(music_path)
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	$YSort.add_child(cutscene_characters_scene.instance().init("Chichi/Classic", Vector2(-70, -22), "Chichi"))
	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", Vector2(-10, 113), "Goku"))
	$YSort.add_child(cutscene_characters_scene.instance().init("Gohan/Kid", Vector2(-10, 124), "Gohan"))
	$YSort/Chichi.play_animation("Stand Down")
	
	$YSort/Goku.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2()))

	Events.emit_signal("show")
	Events.emit_signal("show_zone")
	
	$YSort/Goku.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-10, 55), 1.5, "Walk Up"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-90, 30), 2, "Walk Right", true),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-90, 0), 1.25, "Walk Up"),
	], "Cutscene Stand Up")
	
	yield($YSort/Gohan.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-10, 75), 1.5, "Walk Up"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-70, 15), 2, "Walk Right", true),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-70, 5), 1.25, "Walk Up"),
	], "Stand Up"), "completed")
	
	yield(Utility.pause(0.15), "completed")
	$YSort/Chichi.play_animation("Surprise Down")
	yield($YSort/Chichi/Sprite, "animation_finished")
	$YSort/Chichi.play_animation("Stand Down")
	
	var goku_icon: Texture = Utility.load_icon_texture("Goku/Classic")
	var gohan_icon: Texture = Utility.load_icon_texture("Gohan/Kid")
	var chichi_icon: Texture = Utility.load_icon_texture("Chichi/Classic")
	
	yield(open_dialogue([chichi_icon, ["CHICHI: Gohan! Where have you been? I was so worried..."], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([gohan_icon, ["GOHAN: I was running in the woods when suddenly a dinosaur attacked me, but daddy came to rescue me"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([chichi_icon, ["You were attacked bY WHAT?!"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["GOKU: Don't worry Chichi, Gohan is alright and everything is okay", "Now we have to go, we are late for Master Roshi's reunion"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([gohan_icon, ["See you later mom"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([chichi_icon, ["Fine, but pay attenton Goku, i don't want Gohan get in trouble again"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["You have nothing to worry about Chichi. Let's go now Gohan"], "Player", true, "Cutscene"], 0.25), "completed")

	$YSort/Gohan.play_animation("Walk Right", true)
	yield($YSort/Gohan.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-90, -1), 0.75, "Walk Right", true)], "Stand Right"), "completed")
	$YSort/Gohan.queue_free()
	
	yield($YSort/Goku/Camera.zoom_in(), "completed")
	$YSort/Goku.queue_free()
	$YSort/Chichi.queue_free()
	Events.emit_signal("update_map_data", {"East District 439": {"Kitchen": {"Actual Event": 1, "Event Occurring": true}}}) 
	Events.emit_signal("reset_goals", [0])
	Events.emit_signal("set_goals", [2])
	Events.emit_signal("update_world_map", 2, true)

func chichi_walking() -> void:
	yield(Utility.pause(0), "completed")
	load_npcs([
		NpcData.new("Chichi/Classic", Vector2(-70, -20), {"Default" :[["Master Roshi and your friends are waiting on the island, aren't they? You two should go now"]]}, [
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-70, 35)), 
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(-25, 42)),
			BaseEnemy.PathMovement.new(Direction.Directions.RIGHT, Vector2(35, 42)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(), 0, 2),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(), 0, 4), 
			BaseEnemy.PathMovement.new(Direction.Directions.UP, Vector2(40, -50)), 
			BaseEnemy.PathMovement.new(Direction.Directions.LEFT, Vector2(-40, -50)),
			BaseEnemy.PathMovement.new(Direction.Directions.DOWN, Vector2(-70, -20)), 
		])
	])
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	Events.emit_signal("change_map", "East District 439", Vector2(142.5, 48) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Gohan's Room", Vector2(-45, 89) + Vector2(body.position.x - $Gate2.position.x, 0), Direction.Directions.UP, null)

func _on_Area2D_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$YSort/Door.queue_free()
