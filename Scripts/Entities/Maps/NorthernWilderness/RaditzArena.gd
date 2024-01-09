extends BaseMap

func _init() -> void:
	zone = "Raditz's Landing Site"
	map_name = "Raditz's Landing Site"
	limit_left = -300
	limit_right = 1750
	limit_top = -495
	limit_bottom = 800
	music_path = "VegetaSSJ"
	events = [
		CutsceneEvent.new(
			funcref(self, "raditz_landing_cutscene"),
			CutsceneEvent.CutsceneEndInfo.new("continue", false, false, "East District 439", "East District 439")
			)
		]
		
func raditz_landing_cutscene() -> void:
	zone = "Northern Wilderness"
	AudioManager.play_music("Intro")
	Events.emit_signal("show_zone")
	var attack_ball: AnimatedSprite = load(Paths.ATTACK_BALL).instance()
	attack_ball.position = Vector2(393, 284)
	$YSort.add_child(attack_ball)
	
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	
	var farmer_icon: Texture = Utility.load_icon_texture("Farmer/Classic")
	$YSort.add_child(cutscene_characters_scene.instance().init("Farmer/Classic",Vector2(1000, 248), "Farmer"))
	$YSort/Farmer.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2()))
	
	var raditz_icon: Texture  = Utility.load_icon_texture("Raditz/Classic")
	var raditz_confident_icon: Texture  = Utility.load_icon_texture("Raditz/Confident")
	var raditz_angry_icon: Texture  = Utility.load_icon_texture("Raditz/Angry")
	$YSort.add_child(cutscene_characters_scene.instance().init("Raditz/Classic",Vector2(402.5, 283), "Raditz"))
	$YSort/Raditz.set_z_index(-1)
	
	Events.emit_signal("show")
	yield(Events, "show_completed")
	
	yield(Utility.pause(0.5), "completed")
	yield(open_dialogue([null, ["\n    200 miles West from East City"], "Narrator", false, "Cutscene"], 0.75), "completed")
	
	yield($YSort/Farmer.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(1000, 220), 0.75, "Walk Up"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(1000, 220), 0.75, "Stand Up"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(1030, 220), 0.75, "Walk Right")
		], "Stand Right"), "completed")
	$YSort/Farmer/Camera.disable_smoothing()

	Utility.shake($YSort/Farmer/Camera, "position", $YSort/Farmer/Camera.position, 1.99, -20, 20)
	AudioManager.play_environment_sound("Shake")
	yield(Utility.pause(0.5), "completed")
	$YSort/Farmer.play_animation("Stand Right", true)
	yield(Utility.pause(1.5), "completed")
	AudioManager.stop_environment_sound("Shake")
	$YSort/Farmer/Camera.enable_smoothing()
	
	AudioManager.play_music("BadGuys")
	yield(Utility.pause(0.5), "completed")
	
	yield(open_dialogue([farmer_icon, ["FARMER: What... What was that?! My gosh, something just fell out of the sky at incredible speed. I'll better check it out... godness, why me?"], "Ally", false, "Cutscene"], 0), "completed")
	$YSort/Farmer.play_animation("Stand Right ShotGun", true)
	yield($YSort/Farmer.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(580, 282), 5, "Walk Right ShotGun", true)], "Stand Right ShotGun", true), "completed")

	yield(open_dialogue([farmer_icon, ["I don't like this. That thing made a huge hole. That's no meteor, it's made of steel... IT'S A SPACESHIP AND IT'S OPENING"], "Ally", false, "Cutscene"], 0), "completed")
	attack_ball.play("default")
	yield(Utility.pause(1), "completed")
	$YSort/Raditz.play_animation("Stand Right")
	$YSort/Raditz.set_z_index(1)
	
	yield(open_dialogue([raditz_angry_icon, ["???: So, the creatures on this planet are still alive. Kakarot has failed us"], "Enemy", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([farmer_icon, ["Who are you? What do you want? You are on my property."], "Ally", false,"Cutscene"], 0.25), "completed")
	yield(open_dialogue([raditz_confident_icon, ["Hmm... your power level is puny. Ha. Level five"], "Enemy", true, "Cutscene"], 0), "completed")
	
	yield($YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(475, 282), 1.5, "Walk Right")], "Stand Right"), "completed")
	yield(open_dialogue([farmer_icon, ["Don't come you any closer or i'll shot you"], "Ally", false,"Cutscene"], 0.25), "completed")
	
	$YSort/Farmer.play_animation("Shot", true)
	yield(Utility.pause(0.8), "completed")
	AudioManager.play_environment_sound("ShotBullet")
	yield(Utility.pause(0.5), "completed")
	$YSort/Raditz.play_animation("Ki Blast 2 Right")
	yield($YSort/Farmer/Sprite, "animation_finished")
	yield(Utility.pause(0.5), "completed")
	$YSort/Farmer.play_animation("Stand Right ShotGun", true)
	yield(Utility.pause(0.4), "completed")
	$YSort/Farmer.play_animation("Tear", true)
	yield($YSort/Farmer/Sprite, "animation_finished")
	$YSort/Farmer.play_animation("Stand Right ShotGun", true)
	
	yield(open_dialogue([farmer_icon, ["You st-stopped the bul-bullet... IT'S IMPOSSIBLE"], "Ally", false,"Cutscene"], 0.25), "completed")
	$YSort/Raditz.play_animation("Stand Right")
	
	var camera: KinematicBody2D = $YSort/Farmer/Camera
	$YSort/Farmer.remove_child(camera)
	camera.position = $YSort/Farmer.position
	$YSort.add_child(camera)
	
	yield(open_dialogue([raditz_confident_icon, ["Pathetich"], "Enemy", true, "Cutscene"], 0), "completed")
	$YSort/Raditz.play_animation("Ki Blast 1 Right")
	yield($YSort/Raditz/Sprite, "animation_finished")
	var ki_blast: KiBlast = load(Paths.KI_BLAST).instance()
	ki_blast.position = $YSort/Raditz.position + ki_blast.init(KinematicBody2D.new(), 1, 1, 2, 0)
	add_child(ki_blast)
	AudioManager.play_combact_sound("KiBlast" + str(Utility.random_int(1, 2)) )
	yield(Utility.pause(0.35), "completed")
	ki_blast.delete()
	
	yield($YSort/Farmer.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(700, 282), 1, "Fall", true)], "Fall", true), "completed")
	$YSort/Raditz.play_animation("Stand Right")
	camera.disable_smoothing()
	yield(camera.move([[$YSort/Raditz.position, 2]]), "completed")
	$YSort.remove_child(camera)
	camera.position = Vector2()
	$YSort/Raditz.add_child(camera)
	camera.enable_smoothing()
	
	yield(open_dialogue([raditz_icon, ["The scouter is picking an high power level from over there. He  must be him", "PREPARE YOURSELF KAKAROT"], "Enemy", true, "Cutscene"], 0), "completed")
	$YSort/Raditz.set_z_index(4)
	AudioManager.play_environment_sound("Fly")
	$YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(50, 600), 2.5, "Fly Left Down", false)], "Fly Left Down", false)
	yield(Utility.pause(1), "completed")
	Events.emit_signal("update_map_data",{"Northern Wilderness" : {"Raditz's Landing Site": {"Actual Event" : 1, "Event Occurring": false}}})
