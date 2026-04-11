extends Node

var card_textures = []

func _ready():
	# This node should be added to the root scene (autoload) to preload all cards
	_preload_card_textures()

func _preload_card_textures():
	var card_fronts_folder = "res://assets/Cards (large)/"
	var dir = DirAccess.open(card_fronts_folder)
	
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		
		while file_name != "":
			if not dir.current_is_dir() and file_name.get_extension().to_lower() == "png":
				var texture_path = card_fronts_folder + file_name
				var texture = load(texture_path)
				if texture:
					card_textures.append(texture)
					print("Preloaded: ", texture_path)
			file_name = dir.get_next()
		dir.list_dir_end()
		
		print("Preloaded ", card_textures.size(), " card textures")
	else:
		print("Error: Could not access directory ", card_fronts_folder)

func get_card_textures() -> Array:
	return card_textures
