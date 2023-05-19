extends BaseMap

func _init() -> void:
	zone = "Master Roshi's Island"
	map_name = "Kame House"
	limit_left = -1000
	limit_right = 1000
	limit_top = -1000
	limit_bottom = 1000
	music_path = "Let'sStayInside"
	events = [
		BaseEvent.new(funcref(self, "roshi_porn_magazine_mission")),
		CutsceneEvent.new(
			funcref(self, "raditz_arrival"),
			CutsceneEvent.CutsceneEndInfo.new("ending", true, false, "Master Roshi's Island", "Kame House", Vector2(-50, 115), Direction.Directions.LEFT),
			CutsceneEvent.CutsceneInfo.new("playing", true, false)),
		BaseEvent.new(funcref(self, "gohan_kidnapped"))
	]

func roshi_porn_magazine_mission():
	yield(Utility.pause(0), "completed")
	var npc_scene: PackedScene = load(Paths.NPC)
	$YSort.add_child(npc_scene.instance().init("MasterRoshi/RaditzSaga", "MasterRoshi/RaditzSaga", Vector2(-50, 20.5), 1, {"Default" :[]}, "MasterRoshi"))
	$YSort/MasterRoshi.set_mission(
		{
			"Keys" : {
				"Porn Magazine #1": 1, 
				"Porn Magazine #2": 1, 
				"Porn Magazine #3": 1
				}
		},
		{
			"Start" : ["MASTER ROSHI: Ehy Goku! Can i ask you a favor? Recently i have started building up my porn magazine collection" , "But i seem to have lost a few. If you come across any will you bring them to me?"],
			"Progress": ["I'm still missing", "placeholder"],
			"Completed": []},
		 {}, true, funcref(self, "post_porn_magazine_mission")
	)

	$YSort.add_child(npc_scene.instance().init("Krilin/Classic", "Krilin/Classic",  Vector2(-90, 71.5), 3, {"Default" :[["Ehy Goku, you look much stronger than the last time i saw you!"]]}, "Krilin"))
	$YSort/Krilin.set_movement(10, [])
	
	$YSort.add_child(npc_scene.instance().init("Bulma/Classic", "Bulma/Classic", Vector2(85, 62), 0, {"Default" :[["Is Gohan going to be a great martial artist like you?"]]}, "Bulma"))
	$YSort/Bulma.set_movement(10, [])
	
	$YSort.add_child(npc_scene.instance().init("Gohan/Kid", "Gohan/Kid", Vector2(-15, 130), 3, {"Default" :[["..."]]}, "Gohan"))
	$YSort/Gohan.set_movement(10, [])
	
	var item_scene: PackedScene = load(Paths.ITEM)
	$YSort.add_child(item_scene.instance().init(0, "Keys", "Porn Magazine #1", Vector2(240, -185)))
	$YSort.add_child(item_scene.instance().init(1, "Keys", "Porn Magazine #3", Vector2(-225, 225)))

func post_porn_magazine_mission() -> void:
	Events.emit_signal("update_temporary_data", {"Master Roshi's Island": {"Kame House" : {"Items": 2, "Npcs": ["MasterRoshi"]}, "Second Floor": {"Items": 1}}}, false)
	Events.emit_signal("update_map_data",{"Master Roshi's Island":  {"Second Floor": {"Actual Event" : 1, "Event Occurring": false}}})
	Events.emit_signal("start_cutscene_post_event", events[1])
	
func raditz_arrival(player_info: CutsceneEvent.PlayerInfo) -> void:
	
	var cutscene_characters_scene: PackedScene = load(Paths.CUTSCENE_CHARACTERS)
	$YSort.add_child(cutscene_characters_scene.instance().init("Goku/Classic", player_info.get_position(), "Goku"))
	$YSort/Goku.play_animation(player_info.get_animation(), player_info.get_flip_h())
	$YSort/Goku.add_child(load(Paths.CUTSCENE_CAMERA).instance().init(Vector2(), [], true))
	
	$YSort.add_child(cutscene_characters_scene.instance().init("MasterRoshi/RaditzSaga", $YSort/MasterRoshi.position, "MasterRoshi2"))
	var left: bool = false if $YSort/Goku.position.x - $YSort/MasterRoshi2.position.x > 0 else true
	$YSort/MasterRoshi2.play_animation($YSort/MasterRoshi/Sprite.animation, $YSort/MasterRoshi/Sprite.flip_h)

	$YSort.add_child(cutscene_characters_scene.instance().init("Krilin/Classic", $YSort/Krilin.position, "Krilin2"))
	$YSort/Krilin2.play_animation("Stand " + $YSort/Krilin/Sprite.animation.split(" ")[1], $YSort/Krilin/Sprite.flip_h)
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Bulma/Classic", $YSort/Bulma.position, "Bulma2"))
	$YSort/Bulma2.play_animation("Stand " + $YSort/Bulma/Sprite.animation.split(" ")[1], $YSort/Bulma/Sprite.flip_h)
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Gohan/Kid", $YSort/Gohan.position, "Gohan2"))
	$YSort/Gohan2.play_animation("Stand " + $YSort/Gohan/Sprite.animation.split(" ")[1], $YSort/Gohan/Sprite.flip_h)
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Turtle/Classic", $YSort/Turtle.position, "Turtle2"))

	for character in [$YSort/Gohan, $YSort/Bulma, $YSort/Krilin, $YSort/MasterRoshi, $YSort/Turtle]:
		$YSort.remove_child(character)

	yield($YSort/Goku/Camera.zoom_out(), "completed")
	
	Events.emit_signal("remove_player")
		
	var master_roshi_icon: Texture  = Utility.load_icon_texture("MasterRoshi/RaditzSaga")
	yield(open_dialogue([master_roshi_icon, ["MASTER ROSHI: Thanks Goku, i appreciate that. Let me know if you want me to lend you some of them"], "Ally", not left, "Cutscene"], 0.25), "completed")
	
	var goku_icon: Texture  = Utility.load_icon_texture("Goku/Classic")
	yield(open_dialogue([goku_icon, ["GOKU: I think I'll pass this time"], "Player", not left, "Cutscene"], 0.25), "completed")
	
	AudioManager.play_music("A Threat is near")
	$YSort/Goku.play_animation("Level Up", false)
	yield($YSort/Goku/Sprite, "animation_finished")
	$YSort/Goku.play_animation("Cutscene Stand Down")

	var angry_goku: Texture  = Utility.load_icon_texture("Goku/Angry")
	yield(open_dialogue([angry_goku, ["What is it?"], "Player", not left, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["What's wrong Goku?"], "Ally", not left, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_goku, ["There is something bad heading straight for us"], "Player", not left, "Cutscene"], 0.25), "completed")
	
	var bulma_surprised: Texture  = Utility.load_icon_texture("Bulma/Scared")
	yield(open_dialogue([bulma_surprised, ["BULMA: What?! Are you sure Goku?"], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_goku, ["I'm positive. I've never felt a power like this before"], "Player", not left, "Cutscene"], 0.25), "completed")
	
	var angry_Krilin_icon: Texture  = Utility.load_icon_texture("Krilin/Angry")
	yield(open_dialogue([angry_Krilin_icon, ["KRILIN: Yeah, i feel it now too"], "Ally", false, "Cutscene"], 0.25), "completed")
	
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(20, 80), 1.5, "Walk Right")], "Cutscene Stand Right"), "completed")

	yield(open_dialogue([angry_goku, ["Look! There!"], "Player", not left, "Cutscene"], 0.25), "completed")
		
	for npc in [$YSort/MasterRoshi2, $YSort/Bulma2, $YSort/Gohan2, $YSort/Bulma2, $YSort/Turtle2, $YSort/Krilin2]:
		npc.play_animation("Stand Right", false)
		
	yield(open_dialogue([master_roshi_icon, ["Oh yes, i see it, Goku!"], "Ally", not left, "Cutscene"], 0.25), "completed")
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Raditz", Vector2(450, -170), "Raditz"))

	Events.emit_signal("fade")
	yield(Utility.pause(0.5), "completed")
	var camera: KinematicBody2D = $YSort/Goku/Camera
	$YSort/Goku.remove_child(camera)
	$YSort/Raditz.add_child(camera)
	Events.emit_signal("show")
	
	AudioManager.play_environment_sound("Fly")
	yield($YSort/Raditz.move([
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(150, 25), 1.5, "Fly Left Down"),
		CharacterCutscene.CutsceneCharacterMovement.new(Vector2(150, 80), 1.25, "Enter Map Left", false, true)
	], "Stand Left"), "completed")
	
	yield(Utility.pause(0.5), "completed")
	$YSort/Raditz.remove_child(camera)
	camera.position = $YSort/Raditz.position
	$YSort.add_child(camera)
	yield(camera.move([[$YSort/Goku.position, 2]]), "completed")
	
	var vector: Vector2 = $YSort/Gohan2.position - $YSort/Goku.position + Vector2(-20, 2)
	var time: float = 0.1 * (vector.x if vector.x > vector.y else vector.y)/5
	$YSort/Gohan2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(-20, 2), time, "Walk Right", true)], "Stand Right")
	vector = $YSort/Bulma2.position - $YSort/MasterRoshi2.position + Vector2(-20, 5)
	time = 0.1 * (vector.x if vector.x > vector.y else vector.y)/5
	yield($YSort/Bulma2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/MasterRoshi2.position + Vector2(-20, 5), time, "Walk Right", true)], "Stand Right"), "completed")
		
	var angry_raditz_icon: Texture = Utility.load_icon_texture("Raditz/Angry")
	var confident_raditz_icon: Texture = Utility.load_icon_texture("Raditz/Confident")
	yield(open_dialogue([confident_raditz_icon, ["RADITZ: Ahahah. So we meet again at last, you've grown up. I recognized you, Kakarot"], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_goku, ["Kakarot?"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_raditz_icon, ["That's right! That's your name", "Kakarot, what have you been doing here all these years? Your mission was to terminate all life forms on this planet but you haven't carried it out"], "Enemy", false, "Cutscene"], 0.25), "completed")
	
	yield($YSort/Krilin2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Raditz.position + Vector2(-20, 0), 4, "Walk Right")], "Stand Right"), "completed")
	
	yield(open_dialogue([angry_Krilin_icon, ["Listen mister, i don't know who you are but you obviously got the wrong guy."], "Ally", false, "Cutscene"], 0.25), "completed")
	
	AudioManager.play_environment_sound("Scouter Sound")
	
	yield(open_dialogue([angry_goku, ["KRILIN, WATCH OUT!"], "Player", true, "Cutscene"], 0.25), "completed")
	
	$YSort/Raditz.play_animation("Attack 1 Left")
	AudioManager.play_combact_sound("Punch1")
	yield($YSort/Krilin2.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-10, 5), 0.5, "Fall")], "Fall"), "completed")
	
	$YSort/Raditz.play_animation("Stand Left")

	camera.disable_smoothing()
	AudioManager.play_combact_sound("Explosion2")
	yield(Utility.shake(camera, "position", camera.position, 0.75, -15, 15), "completed")

	yield(open_dialogue([angry_goku, ["KRILIN?! YOU MONSTER"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_goku, ["...A tail?! I don't believe it, he's got a tail too, who are you?"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_raditz_icon, ["Kakarot, you mean to tell me you have no idea who i am?", "What happened to you, kakarot, tell me, did you ever suffer a serious injury on your head when you were young?"], "Enemy", false, "Cutscene"], 0.25), "completed")
	
	var serious_goku: Texture = Utility.load_icon_texture("Goku/Serious")
	yield(open_dialogue([serious_goku, ["Yeah, i don't remember it very well, but you're right. I hit my head when i was a child, i still have a scar where it happened."], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_raditz_icon, ["You stupid fool, then you forgot."], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_goku, ["Forgot what?! What are you talking about?"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([master_roshi_icon, ["Goku... there's something you grandfather tell me you need to know.", "Long ago your grandpa Gohan was walking through the woods when he came upon a crater that was recently made in the ground when he went to", "examinate more closely, he found what would appear to be some sort of spaceship and next to it there you were. Gohan tried to take care of you", "but you were wild, uncontrolable and unusually powerful for a baby. then one day  there was a terrible accident", "You fell into a deep ravine and badly injured your head, you grandfather thinks that he had lost you, but somehow you survived", "And from that day you became and happy and loving boy."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([serious_goku, ["So i'm from outer space, that would explain a lot... Now tell us who you are."], "Player", true, "Cutscene"], 0.25), "completed")
	
	$YSort/Krilin2.play_animation("Stand Down")
	yield($YSort/Krilin2.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-10, 30), 1, "Walk Down")], "Stand Right"), "completed")
	
	yield(open_dialogue([confident_raditz_icon, ["I wasn't expecting to give a history lesson when i came here today, but alrighti'll tell you everything.", "After all you are going to work for me from now on and i do like my subordinates to be well informed.", "You were born on the planet Vegeta, you are a Sayan warrior just like me and i'm Raditz, your big brother"], "Enemy", false, "Cutscene"], 0.25), "completed")
	
	for npc in [$YSort/Bulma2, $YSort/MasterRoshi2, $YSort/Krilin2]:
		npc.play_animation("Surprise Down")
	
	$YSort/Goku.play_animation("Level Up")
	yield($YSort/Goku/Sprite, "animation_finished")
	
	for npc in [$YSort/Bulma2, $YSort/MasterRoshi2, $YSort/Krilin2]:
		npc.play_animation("Stand Right")
		
	$YSort/Goku.play_animation("Cutscene Stand Right")
	
	yield(open_dialogue([angry_goku, ["Why should i believe you?"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_Krilin_icon, ["Then why is Goku on earth if he is from another planet?"], "Ally", true, "Cutscene"], 0.25), "completed")
	
	var radtiz_icon: Texture = Utility.load_icon_texture("Raditz/Classic")
	yield(open_dialogue([radtiz_icon, ["That's simple when we've sent him here, kakarot was given the specific order to clear the planet from his inhabitans, a mission he has failed miserably", "You see, we sayans are some sort of planet brokers. We scanner space for planets who brings high *** on the galactic market, once we find it", "we sent our warriors to purse all life and make them ready to sell. it's a very very profitable business and we take great pride.", "Being efficient in our work. For example if we discover a planet with strong inhabitans we sent a team of adults just to wape them out but for", "planets full of weaklings like this one of our babies is generally sufficient to carry out the order"], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_raditz_icon, ["Kakarot... you are a disgrace, you could have easily wiped out living things on this planet by yourself", "Expecially considering this planet has a nice big boom"], "Enemy", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([serious_goku, ["Let me guess, i was probably supposed to blow up that too?"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_raditz_icon, ["You fool, the moon is the key to allow our true potential... what happened to your tail kakarot?", "Your true power is gone now. Without your tail yo've lost the ability to transform."], "Enemy", false, "Cutscene"], 0.25), "completed")
	
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(40, 0), 1, "Walk Right")], "Cutscene Stand Right"), "completed")
	
	yield(open_dialogue([angry_goku, ["Listen this is my home and these are my friends so it doesn't matter what you're saying. My name is Goku, and i live here, now leave us alone"], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["Interesting, i've noticed your son has a tail. If you won't join us i supposed i'll just have to replace you with the boy, now!"], "Enemy", false, "Cutscene"], 0.25), "completed")

	$YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Raditz.position + Vector2(-20, 0), 0.12, "Walk Left")], "Short Teleport Left")
	
	$YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Raditz.position + Vector2(-50, 0), 0.36, "Attack 1 Right")], "Attack 1 Right")
	
	var ghost_scene: PackedScene = load(Paths.GHOST_ATTACK)
	for i in range(0, 6):
		$YSort.add_child(ghost_scene.instance().init("Goku/Classic", "Attack 1 Right", $YSort/Goku.get_child(0).frame, false, $YSort/Goku.position))
		yield(Utility.pause(0.06), "completed")
	
	$YSort/Raditz.visible = false
	
	$YSort/Raditz.position = Vector2($YSort/Goku.position.x, $YSort/Goku.position.y - 20)
	$YSort/Raditz.visible = true
	$YSort/Raditz.play_animation("Short Teleport Left", false, true)
	yield(Utility.pause(0.3), "completed")
	$YSort/Raditz.play_animation("Attack 1 Down")
	AudioManager.play_combact_sound("Punch1")
	
	yield(Utility.shake(camera, "position", camera.position, 0.75, -15, 15), "completed")
	camera.enable_smoothing()
	
	AudioManager.play_combact_sound("Hit1")
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(0, 45), 0.4, "Hit Up")], "Death"), "completed")
	$YSort/Raditz.play_animation("Stand Down")
	
	yield(Utility.pause(1), "completed")
	yield(open_dialogue([angry_goku, ["Gohan..."], "Player", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([Utility.load_icon_texture("Gohan/KidScared"), ["DAD"], "Ally", true, "Cutscene"], 0.25), "completed")
	
	$YSort/Gohan2.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(60, 115), 0.75, "Walk Right")], "Stand Right")
	yield($YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(75, 120), 0.75, "Walk Left")], "Stand Left"), "completed")
	
	yield(Utility.pause(0.25), "completed")
	yield(open_dialogue([confident_raditz_icon, ["RADITZ: You're coming with me, kid"], "Enemy", false, "Cutscene"], 0.25), "completed")
	$YSort/Gohan2.queue_free()
	yield(Utility.pause(0.25), "completed")
		
	yield(open_dialogue([confident_raditz_icon, ["You have 24 hours to kill a hundred of earthlings and bring them to this island, then you'll join us, and this is not a request", "Do it or you can forget to see your son again"], "Enemy", false, "Cutscene"], 0.25), "completed")
	
	$YSort/Raditz.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-335, -475), 3, "Fly Left Up")], "Stand Left")
	$YSort/Raditz.set_z_index(10)
	AudioManager.play_environment_sound("Fly")
	yield(Utility.pause(2), "completed")
	$YSort/Raditz.queue_free()
	
	$YSort/Krilin2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(-25, 10), 3, "Walk Right")], "Cutscene Stand Right")
	$YSort/MasterRoshi2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(-25, -25), 3, "Walk Right")], "Stand Right")
	yield($YSort/Bulma2.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Goku.position + Vector2(5, -25), 3, "Walk Right")], "Stand Down"), "completed")

	yield(open_dialogue([bulma_surprised, ["Goku, how are you?"], "Ally", false, "Cutscene"], 0.25), "completed")
	
	$YSort/Goku.play_animation("Cutscene Stand Right", true)
	yield(Utility.pause(0.25), "completed")
	
	yield(open_dialogue([master_roshi_icon, ["I'm sorry Goku, there's nothing we could do to stop him. But now we have to go rescue your son"], "Ally", true, "Cutscene"], 0.25), "completed")

	var piccolo_icon: Texture = Utility.load_icon_texture("Piccolo/Classic")
	yield(open_dialogue([piccolo_icon, ["You'll never succeed"], "Ally", true, "Cutscene"], 0.25), "completed")
	
	for npc in [$YSort/Bulma2, $YSort/MasterRoshi2, $YSort/Krilin2, $YSort/Turtle2]:
		npc.play_animation("Stand Right", true)
	
	$YSort.add_child(cutscene_characters_scene.instance().init("Piccolo/Classic", Vector2(-150, -120), "Piccolo"))
	$YSort/Piccolo.set_z_index(5)
	
	yield($YSort/Piccolo.move([CharacterCutscene.CutsceneCharacterMovement.new(Vector2(-150, 115), 1.2, "Enter Map Right")], "Cutscene Stand Right"), "completed")
	
	yield(camera.move([[Vector2(-25, 115), 1]]), "completed")
	
	yield(open_dialogue([angry_Krilin_icon, ["Oh great, what else could go wrong today"], "Ally", false, "Cutscene"], 0.25), "completed")
	
	yield($YSort/Goku.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/Piccolo.position + Vector2(100, 0), 2, "Walk Right", true)], "Cutscene Stand Right", true), "completed")
	
	yield(open_dialogue([serious_goku, ["So, what do you want Piccolo?"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["I've been keeping an eye on your last visitor, i've followed him here, the only chance we have to winning is to fight together", "I know we are enemies but you've seen how much powerful he is."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([serious_goku, ["I don't know, why should i trust you? How do i know you won't turn on me?"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([piccolo_icon, ["I couldn't care less for your child, honestly my reason it's selfish. I won't him to take over the earth, i plan to do it myself", "The idea to fight with you disgust me but this resprite is only temporary, the next time we'll meet it'll as enemies."], "Ally", true, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([serious_goku, ["I promise i'll do everything in mu power to stop you from taking over the world but until then we'are a team, we have a deal"], "Player", false, "Cutscene"], 0.25), "completed")
	yield(open_dialogue([angry_Krilin_icon, ["Unbelievable..."], "Ally", false, "Cutscene"], 0.25), "completed")
	
	AudioManager.play_environment_sound("Fly")
	$YSort/Piccolo.move([CharacterCutscene.CutsceneCharacterMovement.new($YSort/CheckPoint.position + Vector2(0, -15), 1.5, "Fly Up Right")], "Cutscene Stand Down")
	yield(camera.move([[$YSort/CheckPoint.position + Vector2(0, -15), 2]]), "completed")
	yield(Utility.pause(1), "completed")
	$YSort/Piccolo.queue_free()
	yield(Utility.pause(1), "completed")
	
	yield(camera.move([[$YSort/Goku.position, 1.5]]), "completed")
	
	yield(open_dialogue([null, ["\n               Piccolo is now available!"], "Narrator", false, "Cutscene"], 0.25), "completed")

	yield(camera.zoom_in(), "completed") 
	Events.emit_signal("reset_goals", [2])
	Events.emit_signal("set_goals", [1])
	Events.emit_signal("update_world_map", 1, true)
	Events.emit_signal("unlock_character", "Piccolo")
	Events.emit_signal("update_map_data", {"Master Roshi's Island":{ map_name : {"Actual Event": 2, "Event Occurring": true}}})
	
	for npc in [$YSort/MasterRoshi2, $YSort/Krilin2, $YSort/Bulma2, $YSort/Goku, $YSort/Turtle2]:
		npc.queue_free()
		
func gohan_kidnapped():
	yield(Utility.pause(0), "completed")
	var npc_scene: PackedScene = load(Paths.NPC)
	$YSort.add_child(npc_scene.instance().init("MasterRoshi/RaditzSaga", "MasterRoshi/RaditzSaga", Vector2(75, 100), 0, {"Goku" :[["What happened is terrible, you have to rescue the little Gohan or Chichi is going to cut off your balls"]], "Piccolo": [["I could be old, but if you'll betray Goku you won't be forgotten"]]}, "MasterRoshi"))
	$YSort.add_child(npc_scene.instance().init("Krilin/Classic", "Krilin/Classic",  Vector2(75, 135), 0, {"Goku" :[["I'm sorry Goku, i couldn't do anything against him. He's too strong."]], "Piccolo": [["Dont try anything, you monster"]]}, "Krilin"))
	$YSort.add_child(npc_scene.instance().init("Bulma/Classic", "Bulma/Classic", Vector2(105, 100), 0, {"Goku" :[["I'm so worried for your little son... I can't even imagine how much he is scared"]], "Piccolo": [["STAY AWAY FROM ME"]]}, "Bulma"))
	
	for npc in [$YSort/MasterRoshi, $YSort/Krilin, $YSort/Bulma]:
		npc.set_movement(10, [])

func load_standard_entities() -> void:
	$YSort.add_child(load(Paths.NPC).instance().init("Turtle/Classic", "Turtle/Classic",  Vector2(-70, 180), 3, {"Default" :[["Look at the sea... isn't wonderful?", "I spent one fucking week to replicate the same water effect from log2"]]}, "Turtle"))

func _on_Area2D_body_entered(body: KinematicBody2D) -> void:
	AudioManager.play_environment_sound("OpenDoor")
	$YSort/Door.queue_free()

func _on_Gate1_body_entered(body: KinematicBody2D) -> void:
	var door = $YSort.has_node("Door")
	if door: 
		AudioManager.play_environment_sound("OpenDoor")
		$YSort/Door.queue_free()
	Events.emit_signal("change_map", "First Floor", Vector2(72, 293) + Vector2(body.position.x - $Gate1.position.x, 0), Direction.Directions.UP, null)
