extends BaseMap

func _init() -> void:
	zone = "Master Roshi's Home"
	map_name = "First Floor"
	
	music_path = "Let'sStayInside"
	events = [
		CutsceneEvent.new(
			funcref(self, "goku_arrival"),
			CutsceneEvent.CutsceneEndInfo.new("ending", true, false, "Master Roshi's Island", "First Floor", Vector2(70, 245), Direction.Directions.UP),
			CutsceneEvent.CutsceneInfo.new("entering", true)),
	]
	
func goku_arrival() -> void:
	AudioManager.play_music(music_path)
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	var goku_icon: Texture = Utility.load_icon_texture("Goku/Classic")
	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", Vector2(70, 313), "Goku"))

	$YSort/Goku.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2()))

	var gohan_icon: Texture = Utility.load_icon_texture("Gohan/Kid")
	$YSort.add_child(cutscene_characters_scene.instance().init("Gohan/Kid", Vector2(70, 309), "Gohan"))

	var master_roshi_icon: Texture = Utility.load_icon_texture("MasterRoshi/RaditzSaga")
	$YSort.add_child(cutscene_characters_scene.instance().init("MasterRoshi/RaditzSaga", Vector2(-50, 155.5), "MasterRoshi"))
	$YSort/MasterRoshi.play_animation("Stand Right")

	var Krilin_icon: Texture = Utility.load_icon_texture("Krilin/Classic")
	$YSort.add_child(cutscene_characters_scene.instance().init("Krilin/Classic", Vector2(75, 196.5), "Krilin"))
	$YSort/Krilin.play_animation("Cutscene Stand Up")

	var bulma_icon: Texture = Utility.load_icon_texture("Bulma/Classic")
	var bulma_happy_icon: Texture = Utility.load_icon_texture("Bulma/Happy")
	var bulma_surprised_icon: Texture = Utility.load_icon_texture("Bulma/Surprised")
	var bulma_scared_icon: Texture = Utility.load_icon_texture("Bulma/Scared")
	$YSort.add_child(cutscene_characters_scene.instance().init("Bulma/Classic", Vector2(10, 132), "Bulma"))

	Events.emit_signal("show")
	Events.emit_signal("show_zone")

	$YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 245), 2, "Walk Up")],"Cutscene Stand Up")
	yield($YSort/Gohan.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(55, 255), 2.5, "Walk Up")], "Stand Up"), "completed")

	yield(open_dialogue([goku_icon, ["GOKU: Hello Everyone!"], "Player", false, "Cutscene"], 0), "completed")

	$YSort/MasterRoshi.play_animation("Stand Down")
	$YSort/Krilin.play_animation("Cutscene Stand Down")
	yield(Utility.pause(0.25), "completed")

	yield(open_dialogue([Krilin_icon, ["Krilin: Ehy Goku!"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["MASTER ROSHI: Welcome Goku."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([bulma_happy_icon, ["BULMA: Ehy Goku, it's been a lot! Who is the kid?"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([Krilin_icon, ["You tryin' ta earn some extra cash babysitting or something?"], "Ally", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["It's my son."], "Player", false, "Cutscene"], 0.25), "completed")

	$YSort/Krilin.play_animation("Surprise Down")
	$YSort/Bulma.play_animation("Surprise Down")
	$YSort/MasterRoshi.play_animation("Surprise Down")

	yield(Utility.pause(1.1), "completed")
	$YSort/Krilin.play_animation("Cutscene Stand Down")
	$YSort/Bulma.play_animation("Stand Down")
	$YSort/MasterRoshi.play_animation("Stand Down")

	yield(open_dialogue([bulma_surprised_icon, ["YOUR SON? I can't believe it"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["That's right! His name is Son Gohan. Go on, say hello!"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([gohan_icon, ["GOHAN: Good Afternoon"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["Son Gohan? So, you've given him the name of your grandpa. Still this is a suprise to think that Goku would bring a child along!", ], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([bulma_icon, ["Ehy Gohan, how old might you be?"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([gohan_icon, ["I'm four years old"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([bulma_happy_icon, ["Wow. He's got good manners, consideing he's your boy, Goku."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["Chichi is fussy about that. She wants him to be a scholar when he'll grow up"], "Player", false, "Cutscene"], 0.25), "completed")

	$YSort/Bulma.play_animation("Surprise Down")
	yield($YSort/Bulma/Sprite, "animation_finished")
	$YSort/Bulma.play_animation("Stand Down")

	yield(open_dialogue([bulma_surprised_icon, ["Wait, he has a tail?!."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["Yeah, just like i had before, right?"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([bulma_scared_icon, ["S-Say, does anything happen to your boy that's strange in particular?"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["F-For example, does he undergo any changes on nights when the moon is full?"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([goku_icon, ["Nights, when the moon is full? Well, we all go to sleep early and all... How come?"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["It's nothing, it's nothing! In that case, it's all alright! Let's just have a good time all together like old times outside!"], "Ally", true, "Cutscene"], 0.25), "completed")

	$YSort/Krilin.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 315), 3, "Walk Down")], "Cutscene Stand Up")
	$YSort/Bulma.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(80, 140), 2, "Walk Right"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 315), 3.5, "Walk Down")
	], "Stand Up")
	yield($YSort/MasterRoshi.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-30, 250), 2, "Walk Down"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 260), 2, "Walk Right"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 315), 2, "Walk Down")
	], "Stand Up"), "completed")

	yield($YSort/Gohan.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(70, 315), 3, "Walk Down")], "Stand Up"), "completed")
	
	Events.emit_signal("update_maps", {
			"Master Roshi's Island": {
				"Kame House": GameData.Map.new(0, true),
				"First Floor": GameData.Map.new(1, false),
				"Second Floor": GameData.Map.new(0, true)
			}
		})
	Events.emit_signal("update_npc_events", {
		"Master Roshi's Island": {
			"Kame House": GameData.MissionData.new(["MasterRoshi/RaditzSaga:Porn Magazine #1", "MasterRoshi/RaditzSaga:Porn Magazine #3"], ["MasterRoshi/RaditzSaga"]),
			"Second Floor": GameData.MissionData.new(["MasterRoshi/RaditzSaga:Porn Magazine #2"], [])
		}
	})
	
	yield($YSort/Goku/Camera.zoom_in(), "completed")
	
	var characters: Array = [$YSort/Goku, $YSort/Gohan, $YSort/Bulma, $YSort/MasterRoshi, $YSort/Krilin]
	for character in characters:
		character.queue_free()
	
func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	Events.emit_signal("change_map", "Kame House", Vector2(42, -12) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.DOWN, null)

func _on_Gate2_body_entered(body: KinematicBody2D) -> void:
	Events.emit_signal("change_map", "Second Floor", Vector2(39, -42) + Vector2(body.position.x - $Gate2.position.x, 0), Direction.Directions.UP, Direction.Directions.DOWN)
