extends Node

func nextGaussian() -> float:
	var v1: float
	var v2: float
	var s: float
	var firstPass: bool = true

	while firstPass or s >= 1.0 or s == 0:
		v1 = 2.0 * randf() - 1.0
		v2 = 2.0 * randf() - 1.0
		s = v1 * v1 + v2 * v2
		firstPass = false

	s = sqrt((-2.0 * log(s)) / s)

	return v1 * s

func nextGaussian2(mean: float, standard_deviation: float) -> float:
	return mean + nextGaussian() * standard_deviation

func nextGaussian3(mean: float, standard_deviation: float, _min: float, _max: float) -> float:
	var x: float
	var firstPass: bool = true

	while firstPass or x < _min or x > _max:
		x = nextGaussian2(mean, standard_deviation)
		firstPass = false
	return x

func random_int(start: int, end: int) -> int: 
	randomize()
	return randi()%(end - start + 1) + start
	
func pause(time: float) -> void:
	yield(get_tree().create_timer(time), "timeout")

func animate(object: Node, property: String, initial_value, target, time: float, tween = Tween.new()) -> void:
	add_child(tween)
	tween.interpolate_property(object, property, initial_value, target, time, Tween.TRANS_LINEAR, Tween.EASE_IN)
	tween.start()
	yield(tween, "tween_completed")
	remove_child(tween)
	tween.queue_free()

var interrupt_shake: bool = false

func shake(object: Node, property: String, initial_value: Vector2, time: float, min_value: int, max_value: int) -> void:
	interrupt_shake = false
	var i: float = 0.00
	var tween: Tween
	while i < time and not interrupt_shake:
		tween = Tween.new()
		yield(animate(object, property, initial_value, initial_value + Vector2(random_int(min_value, max_value), random_int(min_value, max_value)), 0.05 , tween), "completed")
		i += 0.05
	object.position = initial_value

func interrupt_shake() -> void:
	interrupt_shake = true

func load_sprite(name: String) -> AnimatedSprite:
	return load(Paths.SPRITES + name + ".tscn").instance()

func load_item_texture(image: String) -> Resource:
	return load(Paths.ITEMS_TEXTURES + image + ".png")

func load_icon_boss(boss_name: String) -> Resource:
	return load(Paths.ENEMIES_TEXTURES + boss_name + Paths.PNG_PATH + ".png")

func load_dialogue_texture(type: String) -> Resource:
	return load(Paths.DIALOGUE_TEXTURES + type + ".png")

func load_icon_texture(image: String) -> Resource:
	return load(Paths.ICON_TEXTURES + image + ".png")

func load_key_label_texture(image: String) -> Resource:
	return load(Paths.KEY_LABEL_TEXTURES + image + ".png")

func load_player_gui_texture(image: String) -> Resource:
	return load(Paths.PLAYER_GUI_TEXTURES + image + ".png")

func load_ability_icon(character: String, ability: String) -> Resource:
	return load(Paths.ABILITY_ICONS_TEXTURES + character + "/" + ability +".png")

func load_enemy_gui_texture(image: String) -> Resource:
	return load(Paths.ENEMY_GUI_TEXTURES + image + ".png")

func load_ghost_icon(path: String) -> Resource:
	return load(Paths.CHARACTERS_TEXTURES + path + Paths.GHOST_ICON)

func load_punch_icon(path: String) -> Resource:
	return load(Paths.CHARACTERS_TEXTURES + path + Paths.PUNCH_ICON)

func load_fast_icon(path: String) -> Resource:
	return load(Paths.CHARACTERS_TEXTURES + path + Paths.FAST_ICON)

func load_defense_icon(path: String) -> Resource:
	return load(Paths.CHARACTERS_TEXTURES + path + Paths.DEFENSE_ICON)
