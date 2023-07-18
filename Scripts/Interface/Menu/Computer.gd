extends Control

var sprite: AnimatedSprite
var closed: bool = false

func _ready() -> void:
	$Name.set_red()
	$Description.set_font()
	disable()
	
func init(entity: BaseEntity.MappedEntity) -> void:
	set_sprite(entity)
	set_icon(entity)
	set_values(entity)
	if entity.animate: animate_sprite()

func set_sprite(entity: BaseEntity.MappedEntity) -> void:
	sprite = Utility.load_sprite(entity.name)
	sprite.scale = Vector2(3, 3)
	sprite.position = Vector2(230, 205)
	add_child(sprite)

func set_icon(entity: BaseEntity.MappedEntity) -> void:
	$Icon.texture = Utility.load_icon_texture(entity.name) if Info.get_computer_data().get(entity.name).get("Icon") else null
	
func set_values(entity: BaseEntity.MappedEntity) -> void:
	$Name.init(entity.name.split("/")[0], 20, "Center")
	$Hp.init(entity.stats.get("Actual Health"))
	$Strength.init(entity.stats.get("Attack"))
	var power = entity.stats.get("Power")
	$Power.init(power if power else 0)
	$Endurance.init(entity.stats.get("Endurance"))
	$Description.init(Info.get_computer_data().get(entity.name).get("Description"), 25)

func animate_sprite() -> void:
	var animations: Array = ["Down", "Left", "Up", "Right"]
	var i: int = 0
	closed = false
	while not closed:
		if animations[i] != "Left":
			sprite.play("Walk " + animations[i]) 
		else:
			sprite.flip_h = true
			sprite.play("Walk Right")    
		yield(Utility.pause(1.75), "completed") 
		sprite.flip_h = false
		i = i + 1 if i + 1 != animations.size() else 0
		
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
	
