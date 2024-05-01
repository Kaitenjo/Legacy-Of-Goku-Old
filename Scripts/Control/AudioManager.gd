extends Control

func _ready() -> void:
	Events.connect("music_value_changed", self, "set_music_volume")
	Events.connect("sfx_value_changed", self, "set_sfx_volume")
	var settings: GameData.Settings =  FileManager.load_settings_file()
	$Soundtrack.volume_db = step_to_music_volume(settings.audio.music)
	
	var volume_sfx: int = step_to_sfx_volume(settings.audio.sfx)
	for child in $Sounds.get_children():
		child.volume_db = volume_sfx

func play_music(new_track: String) -> void:
	new_track = Paths.MUSIC + new_track + ".ogg"
	if new_track != $Soundtrack.stream.resource_path:
		$Soundtrack.stream = load(new_track)
		$Soundtrack.play()
		
func stop_music() -> void:
	$Soundtrack.stop()

func play_combact_sound(track: String) -> void:
	play_sound(Paths.COMBACT_AUDIOS + track + Paths.WAV_EXTENTION)

func play_environment_sound(track: String) -> void:
	play_sound(Paths.ENVIRONMENT_AUDIOS + track + Paths.WAV_EXTENTION)

func play_interface_sound(track: String) -> void:
	play_sound(Paths.INTERFACE_AUDIOS + track + Paths.WAV_EXTENTION)

func stop_combact_sound(track: String) -> void:
	stop_sound(Paths.COMBACT_AUDIOS + track + Paths.WAV_EXTENTION)

func stop_environment_sound(track: String) -> void:
	stop_sound(Paths.ENVIRONMENT_AUDIOS + track + Paths.WAV_EXTENTION)

func stop_interface_sound(track: String) -> void:
	stop_sound(Paths.INTERFACE_AUDIOS + track + Paths.WAV_EXTENTION)

func play_sound(path: String) -> void:
	for audio in $Sounds.get_children():
		if not audio.playing:
			audio.stream = load(path)
			audio.play()
			return
			
func stop_sound(path: String) -> void:
	for audio in $Sounds.get_children():
		if audio.playing and audio.stream.resource_path == path:
			audio.stop()
			return

func step_to_music_volume(step: int) -> int:
	return -80 if step == 0 else -44 + (4* step)
	
func set_music_volume(step: int) -> void:
	$Soundtrack.volume_db = step_to_music_volume(step)

func step_to_sfx_volume(step: int) -> int:
	return -80 if step == 0 else -24 + (4* step)
	
func set_sfx_volume(step: int) -> void:
	var volume_sfx: int = step_to_sfx_volume(step)
	for child in $Sounds.get_children():
		child.volume_db = volume_sfx
