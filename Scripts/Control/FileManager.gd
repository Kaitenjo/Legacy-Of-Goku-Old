extends Node
class_name FileManager

static func init() -> void:
	var dir: Directory = Directory.new()
	
	for path in [Paths.MAPS, Paths.CHARACTERS, Paths.LOCAL, Paths.LOCAL_MAPS, Paths.LOCAL_CHARACTERS]: 
		if not dir.dir_exists(path): dir.make_dir(path)
	
static func create_file(path: String, data: Dictionary) -> void:
	var file: File = File.new()
	file.open(path, File.WRITE)
	file.store_line(to_json(data))
	file.close()

static func file_exists(path: String) -> bool:
	return Directory.new().file_exists(path)
	
static func update_file(path: String, data: Dictionary) -> void:
	Directory.new().remove(path)
	create_file(path, data)
	
static func load_file(path: String) -> Dictionary:
	var file = File.new()
	file.open(path, File.READ)
	return parse_json(file.get_as_text())

static func update_local_characters_file(file: String, data: Dictionary) -> void:
	update_local_file(Paths.LOCAL_CHARACTERS + file, data) 

static func update_local_maps_file(file: String, data: Dictionary) -> void:
	update_local_file(Paths.LOCAL_MAPS + file, data)

static func update_local_file(file: String, data: Dictionary) -> void:
	if not "." in file: file += ".save"
	update_file(file, data) if file_exists(file) else create_file(file, data) 
	
static func load_local_map_file(file: String) -> Dictionary:
	if not "." in file: file += ".save"
	return load_file((Paths.LOCAL_MAPS if file_exists(Paths.LOCAL_MAPS + file) else Paths.MAPS) + file)

static func load_local_characters_file(file: String) -> Dictionary:
	if not "." in file: file += ".save"
	return load_file((Paths.LOCAL_CHARACTERS if file_exists(Paths.LOCAL_CHARACTERS + file) else Paths.CHARACTERS) + file)

static func delete_local_files() -> void:
	for path in [Paths.LOCAL_CHARACTERS, Paths.LOCAL_MAPS]: delete_all_files_in_folder(path)
	if file_exists(Paths.LOCAL_CHARACTERS + Paths.CHARACTERS_UNLOCKED) : Directory.new().remove(Paths.LOCAL_CHARACTERS + Paths.CHARACTERS_UNLOCKED)

static func delete_game_data() -> void:
	Directory.new().remove(Paths.SAVE)
	for path in [Paths.CHARACTERS, Paths.MAPS]: delete_all_files_in_folder(path)

static func delete_all_files_in_folder(path: String) -> void:
	var dir: Directory = Directory.new()
	var file: String
	
	dir.open(path)
	dir.list_dir_begin(true)
		
	while true:
		file = dir.get_next()
		if file: dir.remove(file)
		else: break
	dir.list_dir_end()

static func create_game_data() -> void:
	create_file(Paths.CHARACTERS + Paths.CHARACTERS_UNLOCKED, Info.get_characters_unlocked())
	var characters_data = Info.get_characters()
	var areas_data = Info.get_areas()
	for character in characters_data.keys(): create_file(Paths.CHARACTERS + character + ".save", characters_data.get(character))
	for area      in areas_data.keys():      create_file(Paths.MAPS + area + ".save", areas_data.get(area))
	
static func save_game(game_data: Dictionary) -> void:
	update_file(Paths.SAVE, game_data) if file_exists(Paths.SAVE) else create_file(Paths.SAVE, game_data)

	var dir: Directory = Directory.new()
	var filename: String
	dir.open(Paths.LOCAL_MAPS)
	dir.list_dir_begin(true)
	while true:
		filename = dir.get_next()
		if filename: dir.copy(Paths.LOCAL_MAPS + filename, Paths.MAPS + filename)
		else:        break
	dir.list_dir_end()
		
	dir.change_dir(Paths.LOCAL_CHARACTERS)
	dir.list_dir_begin(true)
	while true:
		filename = dir.get_next()
		if filename: dir.copy(Paths.LOCAL_CHARACTERS + filename, Paths.CHARACTERS + filename)
		else:        break
	dir.list_dir_end()
	
	if file_exists(Paths.LOCAL_CHARACTERS + Paths.CHARACTERS_UNLOCKED):
		update_file(Paths.LOCAL_CHARACTERS + Paths.CHARACTERS_UNLOCKED, load_file(Paths.LOCAL_CHARACTERS + Paths.CHARACTERS_UNLOCKED))

static func delete_updates_file() -> void:
	Directory.new().remove(Paths.UPDATE)
