extends BaseMap

func _init() -> void:
	music_path = "Intro"
	map_name = "Space"
	zone = "Space"
	events = [
		CutsceneEvent.new(
			funcref(self, "raditz_arriving"),
			CutsceneEvent.CutsceneEndInfo.new("continue", false, false, "Northern Wilderness", "Raditz's Landing Site"),
			CutsceneEvent.CutsceneInfo.new("entering", true, false)
		)
	]

func raditz_arriving() -> void:
	AudioManager.play_music(music_path)
	add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2(-500, 250)))
	$Camera.disable_smoothing()
	$YSort.add_child(load(Paths.CUTSCENE_CHARACTERS).instance().init("AttackBallSpace", Vector2(0, 350), "AttackBall"))
	
	Events.emit_signal("show")
	yield(Events, "show_completed")
	
	yield(Utility.pause(0.25), "completed")
	yield(open_dialogue([null, ["      Five Years Have passed since \n    Goku fought Piccolo in the 23rd \n    World Martial Arts Tournament", "       Goku brought peace on Earth \n     defeating the son of the Great \n    Demon King Piccolo. But a new \n  menace will soon break this peace"], "Narrator", false, "Cutscene"], 0), "completed")

	yield($Camera.move([[Vector2(-500, 350), 1.75], [Vector2(-500, 350), 0.5]]), "completed")

	yield($YSort/AttackBall.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-1500, $YSort/AttackBall.position.y), 0.5, "default")], "default"), "completed")
	
	Events.emit_signal("fade")
	yield(Events, "fade_completed")
	
	$Camera.position = Vector2()
	$YSort/AttackBall.position = Vector2()
	$Camera.move([[Vector2(-9223372036, 0), 3074457]])
	$YSort/AttackBall.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-9223372036, 0), 3074457, "default")], "default")

	Events.emit_signal("show")
	yield(Utility.pause(0.8), "completed")
	yield(open_dialogue([null, ["     From the deepest angles of the \n   galaxy a spaceship is travelling to \n                                Earth"], "Narrator", false, "Cutscene"], 0), "completed")
	$Camera.stop()
	$Camera.slow_down()
	yield(Utility.pause(1.5), "completed")
	Events.emit_signal("fade")
	yield(Utility.pause(0.6), "completed")
	
	$YSort/AttackBall.modulate = "cecece"
	$YSort/AttackBall.stop()

	$Camera.position = $Earth.position
	$YSort/AttackBall.rotation_degrees = -50
	$YSort/AttackBall.scale = Vector2(0.05, 0.05)
	$YSort/AttackBall.position = $Earth.position - Vector2(-130, 160)

	Events.emit_signal("show")
	yield(Utility.pause(0.5), "completed")
	
	$YSort/AttackBall.set_z_index(-1)
	yield($YSort/AttackBall.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(1375,705), 2.75, "default")], "default"), "completed")
	$YSort/AttackBall.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/AttackBall.position, 2, "default")], "default")
	
	Events.emit_signal("fade")
	yield(Utility.pause(0.5), "completed")



