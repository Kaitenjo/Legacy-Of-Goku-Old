extends Node

const version: Dictionary = {
	"version" : 0
}

func _ready() -> void:
	if FileManager.file_exists(Paths.UPDATE):
		var data = FileManager.load_file(Paths.UPDATE)
		var current_version = FileManager.load_file(Paths.UPDATE_VERSION)["version"] + 1
		for i in range(current_version, data.keys().size() + 1):
			var current_data = data[str(i)]
			for category in current_data.keys():
				match category:
					"Maps":
						for area in current_data[category].keys():
							var area_data = FileManager.load_file(Paths.MAPS + area + ".save")
							if area_data:
								for map in current_data[category][area].keys():
									if not data.has(map):
										area_data[map] = current_data[category][area][map]
									else:
										for key2 in current_data[category][area][map].keys():
											area_data[map][key2] = current_data[category][area][map][key2]
								FileManager.update_file(Paths.MAPS + area + ".save", area_data)
		FileManager.update_file(Paths.UPDATE_VERSION, {"version": data.keys().size()})
		FileManager.delete_updates_file()
