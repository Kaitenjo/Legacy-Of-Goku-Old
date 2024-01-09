extends BaseMap

func _init() -> void:
	zone = "NorthEast Mountains"
	map_name = "Mountains"
	music_path = "BadGuys"
	limit_left = -1000000000
	limit_right = 1000000000
	limit_top = -1000000000
	limit_bottom = 1000000000
	events = [
		CutsceneEvent.new(
			funcref(self, "piccolo_meets_raditz"),
			CutsceneEvent.CutsceneEndInfo.new("continue", false, false, "East District 439", "Kitchen")),
	]

func piccolo_meets_raditz() -> void:
	AudioManager.play_music(music_path)
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Piccolo/Classic", Vector2(-50, 305), "Piccolo"))
	$YSort/Piccolo.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2()))
	
	Events.emit_signal("show")
	Events.emit_signal("show_zone")
	$YSort.add_child(cutscene_characters_scene.instance().init("Raditz/Classic", Vector2(700, $YSort/Piccolo.position.y), "Raditz"))	
	
	var piccolo_icon: Texture = Utility.load_icon_texture("Piccolo/Classic")
	yield($YSort/Piccolo.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-50, 305), 1.25, "Cutscene Stand Right", true)], "Cutscene Stand Right", false), "completed")
	yield(open_dialogue([piccolo_icon, ["PICCOLO: What is this?!. I've never felt such power..."], "Ally", true, "Cutscene"], 0), "completed")
	yield($YSort/Piccolo.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-25, 305), 0.75, "Walk Right")], "Walk Right"), "completed")
	$YSort/Piccolo.play_animation("Surprise Right")
	yield($YSort/Piccolo/Sprite, "animation_finished")
	$YSort/Piccolo.play_animation("Cutscene Stand Right")
	
	yield(open_dialogue([piccolo_icon, ["It can't be Goku, it's too horrible."], "Ally", true, "Cutscene"], 0.25), "completed")
	Events.emit_signal("fade")
	yield(Utility.pause(0.5), "completed")
	var camera: KinematicBody2D = $YSort/Piccolo/Camera
	$YSort/Piccolo.remove_child(camera)
	$YSort/Raditz.add_child(camera)
	yield(Utility.pause(0.5), "completed")
	Events.emit_signal("show")
	camera.disable_smoothing()
	AudioManager.play_environment_sound("Fly")
	yield($YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(135, 305), 2.2, "Fly Left")], "Stand Left"), "completed")
	$YSort/Raditz.remove_child(camera)
	camera.position = $YSort/Raditz.position
	add_child(camera)
	yield($Camera.move([[Vector2(55, 305), 0.75]]), "completed")
	camera.enable_smoothing()
	var raditz_icon: Texture = Utility.load_icon_texture("Raditz/Classic")
	var confident_raditz_icon: Texture = Utility.load_icon_texture("Raditz/Confident")
	
	yield(open_dialogue([raditz_icon, ["RADITZ: Excuse me for dropping in. I'm trying to find a man named Kakarot, i thought you were him."], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["Well you thought wrong. Now turn around and get outta here before I get angry."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["You are a very funny man."], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["Believe me, you have no idea. Now get lost!"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["Teh he he. Oh, you'd like that, wouldn't you?", "Power level 322. I can tell you're not from this planet, but you'd be a fool to attack me...with such an insufficient power.", "Ha ha ha ha ha ha ha ha."], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["Now, listen to me. You came here. I have no intention of starting a fight."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["I actually do."], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["Grr... alright, if that's the way he wants it!"], "Ally", true, "Cutscene"], 0), "completed")

	$YSort/Piccolo.play_animation("Ki Blast 1 Right")
	var ki_blast: KiBlast = load(Paths.KI_BLAST).instance()
	ki_blast.position = $YSort/Piccolo.position + ki_blast.init(KinematicBody2D.new(), 1, 1, 1, 0)
	add_child(ki_blast)
	AudioManager.play_combact_sound("KiBlast" + str(Utility.random_int(1, 2)) )
	yield(Utility.pause(0.5), "completed")
	ki_blast.delete()
	
	var explosion_scene: PackedScene = load(Paths.EXPLOSION)
	
	for i in range(0, 15):
		var explosion: AnimatedSprite = explosion_scene.instance()
		var random: RandomNumberGenerator = RandomNumberGenerator.new()
		random.randomize()
		explosion.position = $YSort/Raditz.position + Vector2(random.randf_range(-8, 8), random.randf_range(-16, 16))
		add_child(explosion)
		explosion.play("default")
		AudioManager.play_combact_sound("Explosion" + str(Utility.random_int(1, 2)) )
		yield(Utility.pause(0.15), "completed")
		
		if i == 7: $YSort/Piccolo.play_animation("Cutscene Stand Right")
	
	$YSort/Piccolo.play_animation("Surprise Right")
	yield($YSort/Piccolo/Sprite, "animation_finished")
	$YSort/Piccolo.play_animation("Cutscene Stand Right")
	
	yield(open_dialogue([piccolo_icon, ["What?!?! That's impossible!"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["Ha ha ha. Impressive. You actually managed to singe some of my leg hair. But allow me to demonstrate a more effective attack.", "It's one of my favorites. I call it a double sunday. Now, see if you can follow this one"], "Enemy", false, "Cutscene"], 0.5), "completed")
	AudioManager.play_environment_sound("Scouter Sound")
	yield(open_dialogue([raditz_icon, ["Uh? Well, I guess it's your lucky day green man, There it is. Just on the edge of my scouter's range. And it's big.", "It must be the largest power level on this planet. It's Kakarot. This time I'm sure"], "Enemy", false, "Cutscene"], 0.25), "completed")

	AudioManager.play_environment_sound("Fly")
	yield($YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(315, 510), 1.75, "Fly Right Down")], "Stand Left"), "completed")
	$YSort/Raditz.queue_free()
	yield(Utility.pause(1), "completed")
	
	yield($Camera.move([[$YSort/Piccolo.position, 1]]), "completed")
	
	yield(Utility.pause(0.5), "completed")
	yield(open_dialogue([piccolo_icon, ["I don't believe it. I hit 'im full force and he didn't even flinch. This guy could be a problem..."], "Ally", true, "Cutscene"], 0.25), "completed")
	
