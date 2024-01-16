extends Control

var sprite: AnimatedSprite
var closed: bool = false
var animation: String

func _ready() -> void:
	$Name.set_red()
	$Description.set_font()
	disable()
	
func init(entity: BaseEntity.ScouterData) -> void:
	set_sprite(entity)
	set_icon(entity)
	set_values(entity)
	animation = "Walk " if entity.animate else "Stand "
	animate_sprite()

func set_sprite(entity: BaseEntity.ScouterData) -> void:
	sprite = Utility.load_sprite(entity.name)
	sprite.scale = Vector2(3, 3)
	sprite.position = Vector2(230, 205)
	add_child(sprite)

func set_icon(entity: BaseEntity.ScouterData) -> void:
	$Icon.texture = Utility.load_icon_texture(entity.name) if entity.display_info.icon else null
	
func set_values(entity: BaseEntity.ScouterData) -> void:
	$Name.init(entity.name.split("/")[0], 20, "Center")
	$Hp.init(entity.stats.health)
	$Strength.init(entity.stats.attack)
	var power = entity.stats.power
	$Power.init(power if power else 0)
	$Endurance.init(entity.stats.endurance)
	$Description.init(entity.display_info.description, 25)

func animate_sprite() -> void:
	var directions: Array = ["Down", "Left", "Up", "Right"]
	var i: int = 0
	closed = false
	while not closed:
		if directions[i] != "Left":
			sprite.play(animation + directions[i]) 
		else:
			sprite.flip_h = true
			sprite.play(animation + "Right")    
		yield(Utility.pause(1.75), "completed") 
		sprite.flip_h = false
		i = i + 1 if i + 1 != directions.size() else 0
		
func _input(event):
	if Input.is_action_just_pressed("back"):
		closed = true
		Events.emit_signal("change_scouter_interface", "Detector", [])

func enable() -> void:
	set_process_input(true) 
	for node in $Effects.get_children():
		node.enable()
		
func disable() -> void:
	set_process_input(false)
	for node in $Effects.get_children():
		node.disable()
	
func reset() -> void:
	remove_child(sprite)
	
