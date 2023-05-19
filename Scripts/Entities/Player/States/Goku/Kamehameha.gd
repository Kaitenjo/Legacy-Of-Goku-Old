extends AbilityRayState

func _init():
	animations = ["Kame"]
	ability_scene = load(Paths.KAMEHAMEHA)
	charge_time = 0.5
