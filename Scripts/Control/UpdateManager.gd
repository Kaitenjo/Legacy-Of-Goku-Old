extends Node

func _ready() -> void:
	if FileManager.file_exists(Paths.UPDATE):
		var data = FileManager.load_file(Paths.UPDATE)
		var settings = FileManager.load_file(Paths.SETTINGS)
		settings["version"] += 1
		for i in range(settings.get("version"), data.keys().size() + 1):
			var current_data = data.get(str(i))
			for area in current_data.keys():
				var area_data = FileManager.load_file(Paths.MAPS + area + ".save")
				if area_data:
					for map in current_data.get(area).keys():
						if not data.has(map): area_data[map] = current_data.get(area).get(map)
						else:
							for value in current_data.get(area).get(map).keys():
								area_data[map][value] = current_data.get(area).get(map).get(value)
				FileManager.update_file(Paths.MAPS + area + ".save", area_data)
		FileManager.update_file(Paths.SETTINGS, settings)
		FileManager.delete_updates_file()
