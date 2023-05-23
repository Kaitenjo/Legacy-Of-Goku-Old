extends Node

var resolution: Vector2
var text_speed: float
var zoom_camera: Vector2
var ux: bool

const settings: Dictionary = {
	"audio": {
		"music": 4,
		"sfx": 4
	},
	"text_speed": 4,
	"zoom_camera": 8,
	"ux": false,
	"version": 0
}

func _ready() -> void:
	Events.connect("zoom_camera_value_changed", self, "update_zoom_camera")
	resolution = OS.get_window_size() / Vector2(1360, 768)
	var new_settings = settings
	var file: File = File.new()
	if not file.file_exists(Paths.SETTINGS): FileManager.create_file(Paths.SETTINGS, settings)
	else: new_settings = FileManager.load_file(Paths.SETTINGS)
	update_text_speed(new_settings["text_speed"])
	update_zoom_camera(new_settings["zoom_camera"])
	update_ux(new_settings["ux"])

func update_text_speed(val: int) -> void:
	text_speed = 5 * 0.01 / (val + 1)

func update_zoom_camera(val: int) -> void:
	var decrease = (Vector2(0.4, 0.4) - Vector2(0.2, 0.2))/(8 * resolution)
	zoom_camera =  Vector2(0.4, 0.4)/resolution - (8 - val) * decrease
	Events.emit_signal("update_zoom_camera")

func update_ux(val: bool):
	ux = val
	Events.emit_signal("update_ux", val)
	
	
