extends Control

func _ready() -> void:
	Events.connect("update_health", self, "update_health")
	Events.connect("update_energy", self, "update_energy")
	Events.connect("update_defense", self, "update_defense")
	Events.connect("update_experience", self, "update_experience")
	
func load_character(new_player_stats: GameData.PlayerStats) -> void:
	$Life.max_value = new_player_stats.max_health
	$Life.value = new_player_stats.health
	$Experience.max_value = new_player_stats.exp_next_level
	$Experience.value = new_player_stats.experience
	$Shield.max_value = new_player_stats.endurance
	$Shield.value = new_player_stats.shield
	$Energy.max_value = new_player_stats.max_energy
	$Energy.value = new_player_stats.energy
	
#NO await for these 4 functions
func update_health(new_hp: int) -> void:
	Utility.animate($Life, "value", $Life.value, new_hp, 0.05)   

func update_energy(new_energy: int) -> void:
	Utility.animate($Energy, "value", $Energy.value, new_energy, 0.05)

func update_defense(new_shield: int) -> void:
	Utility.animate($Shield, "value", $Shield.value, new_shield, 0.05)
	
func update_experience(experience: int) -> void: # TODO Standardize this sum like hp and energy
	Utility.animate($Experience, "value", $Experience.value, $Experience.value + experience, 0.05)

func level_up(exp_next_level: int, actual_exp: int, new_hp: int, new_energy: int, new_shield: int) -> void:
	$Life.max_value = new_hp
	$Energy.max_value = new_energy
	$Shield.max_value = new_shield
	$Experience.max_value = exp_next_level
	$Experience.value = 0
	update_health(new_hp)
	update_energy(new_energy)
	update_defense(new_shield)
	update_experience(actual_exp)

func move_on_screen() -> void:
	yield(move(-175 + 185 * Settings.resolution.y), "completed")

func move_off_screen() -> void:
	yield(move(-175 * Settings.resolution.y), "completed")

func move(y: int) -> void:
	yield(Utility.animate(self, "rect_position", rect_position, Vector2(0, y), 0.75), "completed")
