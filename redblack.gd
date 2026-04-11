extends Node2D

@onready var card_sprite = $Card1
@onready var button = $"../btnRed"
@onready var button2 = $"../btnBlack"
@onready var next1 = $"../btnhigh"
@onready var next2 = $"../btnlow"
@onready var restart = $"../btnRestart"
@onready var betValue = $"../HBox/lblBet"
@onready var winValue = $"../HBox2/lblWin"
@onready var btnCashOut = $"../btnCashOut"

# Use a folder path that will work in exports
var card_fronts_folder = "res://assets/Cards (large)/"
var available_card_fronts = []
var current_card_value = 0 

func _ready():
	GameState.money -= int(betValue.text) 
	betValue.text = str(GameState.bet)
	print(GameState.money)
	
	# Show chips based on bet amount
	_update_chip_visibility(int(betValue.text))
	
	button.pressed.connect(_on_button_pressed)
	button2.pressed.connect(_on_button_pressed2)
	restart.pressed.connect(on_restart_pressed)
	
	btnCashOut.visible = false
	
	_load_card_fronts()

func _update_chip_visibility(bet_amount):
	# Get all chip nodes
	var chips_node = $"../chips"
	if not chips_node:
		return
		
	# Hide all chips first
	for child in chips_node.get_children():
		child.visible = false
	
	# Show chips based on bet amount
	match bet_amount:
		100:
			_set_chip_visible(chips_node, ["8336946", "8336947", "8336948"])
		500:
			_set_chip_visible(chips_node, ["8336946", "8336947", "8336948", "8336953", "8336954", "8336955"])
		1000:
			_set_chip_visible(chips_node, ["8336946", "8336947", "8336948", "8336953", "8336954", "8336955", "8336951", "8336952", "8336958"])
		_:
			_set_chip_visible(chips_node, ["8336946", "8336947", "8336948", "8336953", "8336954", "8336955", "8336951", "8336952", "8336958", "8336956", "8336957"])

func _set_chip_visible(chips_node, chip_names):
	for chip_name in chip_names:
		var chip = chips_node.get_node_or_null(chip_name)
		if chip:
			chip.visible = true

func _load_card_fronts():
	# Clear the array first
	available_card_fronts.clear()
	
	# Use ResourceLoader to get all files in the directory
	var dir = DirAccess.open(card_fronts_folder)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		
		while file_name != "":
			if not dir.current_is_dir() and file_name.get_extension().to_lower() == "png":
				var texture_path = card_fronts_folder + file_name
				# Preload the texture to ensure it's available
				var texture = load(texture_path)
				if texture:
					available_card_fronts.append(texture_path)
					print("Loaded card: ", file_name)
			file_name = dir.get_next()
		dir.list_dir_end()
		
		print("Loaded ", available_card_fronts.size(), " card fronts")
		_setup_fallback_cards()
	else:
		print("Error: Could not access directory ", card_fronts_folder)
		# Fallback: manually define some card paths if directory access fails
		_setup_fallback_cards()

func _setup_fallback_cards():
	# Fallback card paths in case directory scanning fails in exports
	var fallback_cards = [
		"res://assets/Cards (large)/card_diamonds_02.png",
		"res://assets/Cards (large)/card_diamonds_03.png",
		"res://assets/Cards (large)/card_diamonds_04.png",
		"res://assets/Cards (large)/card_diamonds_05.png",
		"res://assets/Cards (large)/card_diamonds_06.png",
		"res://assets/Cards (large)/card_diamonds_07.png",
		"res://assets/Cards (large)/card_diamonds_08.png",
		"res://assets/Cards (large)/card_diamonds_09.png",
		"res://assets/Cards (large)/card_diamonds_10.png",
		"res://assets/Cards (large)/card_diamonds_A.png",
		"res://assets/Cards (large)/card_diamonds_J.png",
		"res://assets/Cards (large)/card_diamonds_Q.png",
		"res://assets/Cards (large)/card_diamonds_K.png",
		"res://assets/Cards (large)/card_hearts_02.png",
		"res://assets/Cards (large)/card_hearts_03.png",
		"res://assets/Cards (large)/card_hearts_04.png",
		"res://assets/Cards (large)/card_hearts_05.png",
		"res://assets/Cards (large)/card_hearts_06.png",
		"res://assets/Cards (large)/card_hearts_07.png",
		"res://assets/Cards (large)/card_hearts_08.png",
		"res://assets/Cards (large)/card_hearts_09.png",
		"res://assets/Cards (large)/card_hearts_10.png",
		"res://assets/Cards (large)/card_hearts_A.png",
		"res://assets/Cards (large)/card_hearts_J.png",
		"res://assets/Cards (large)/card_hearts_Q.png",
		"res://assets/Cards (large)/card_hearts_K.png",
		"res://assets/Cards (large)/card_clubs_02.png",
		"res://assets/Cards (large)/card_clubs_03.png",
		"res://assets/Cards (large)/card_clubs_04.png",
		"res://assets/Cards (large)/card_clubs_05.png",
		"res://assets/Cards (large)/card_clubs_06.png",
		"res://assets/Cards (large)/card_clubs_07.png",
		"res://assets/Cards (large)/card_clubs_08.png",
		"res://assets/Cards (large)/card_clubs_09.png",
		"res://assets/Cards (large)/card_clubs_10.png",
		"res://assets/Cards (large)/card_clubs_A.png",
		"res://assets/Cards (large)/card_clubs_J.png",
		"res://assets/Cards (large)/card_clubs_Q.png",
		"res://assets/Cards (large)/card_clubs_K.png",
		"res://assets/Cards (large)/card_spades_02.png",
		"res://assets/Cards (large)/card_spades_03.png",
		"res://assets/Cards (large)/card_spades_04.png",
		"res://assets/Cards (large)/card_spades_05.png",
		"res://assets/Cards (large)/card_spades_06.png",
		"res://assets/Cards (large)/card_spades_07.png",
		"res://assets/Cards (large)/card_spades_08.png",
		"res://assets/Cards (large)/card_spades_09.png",
		"res://assets/Cards (large)/card_spades_10.png",
		"res://assets/Cards (large)/card_spades_A.png",
		"res://assets/Cards (large)/card_spades_J.png",
		"res://assets/Cards (large)/card_spades_Q.png",
		"res://assets/Cards (large)/card_spades_K.png"
	]
	
	for card_path in fallback_cards:
		if ResourceLoader.exists(card_path):
			available_card_fronts.append(card_path)
	
	print("Using fallback cards: ", available_card_fronts.size(), " cards loaded")

func _extract_card_value(card_path: String) -> int:
	var file_name = card_path.get_file().get_basename()
	var card_name_parts = file_name.split("_")
	
	if card_name_parts.size() > 0:
		var card_rank = card_name_parts[2]
		print(card_rank)
		
		match card_rank:
			"A": return 1
			"02": return 2
			"03": return 3
			"04": return 4
			"05": return 5
			"06": return 6
			"07": return 7
			"08": return 8
			"09": return 9
			"10": return 10
			"J": return 11
			"Q": return 12
			"K": return 13
			_: return 0
	
	return 0

func _check_card_suit(file_path):
	var file_name = file_path.get_file()
	file_name = file_name.to_lower()
	
	if "diamond" in file_name:
		return "Diamonds"
	elif "heart" in file_name:
		return "Hearts"
	elif "spade" in file_name:
		return "Spades"
	elif "club" in file_name:
		return "Clubs"
	else:
		return "Unknown"

func _on_button_pressed():
	if available_card_fronts.size() > 0:
		var random_index = randi() % available_card_fronts.size()
		var random_card_path = available_card_fronts[random_index]
		
		var suit = _check_card_suit(random_card_path)
		print("Card suit: ", suit)
		
		var texture = load(random_card_path)
		if texture:
			card_sprite.texture = texture
			
			current_card_value = _extract_card_value(random_card_path)
			print("Changed to card: ", random_card_path, " (", suit, ", Value: ", current_card_value, ")")
			button.visible = false
			button2.visible = false
			
			if suit == "Spades" or suit == "Clubs":
				_end_game()
				return
				
			GameState.win = 0
			var win = int(betValue.text)
			GameState.win = GameState.win + win
			winValue.text = str(GameState.win)
			
			$"../cardsfx2".play()
			
			next1.visible = true
			next2.visible = true
			btnCashOut.visible = true
			
			_store_card_value_for_next_scene()
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")

func _on_button_pressed2():
	if available_card_fronts.size() > 0:
		var random_index = randi() % available_card_fronts.size()
		var random_card_path = available_card_fronts[random_index]
		
		var suit = _check_card_suit(random_card_path)
		print("Card suit: ", suit)
		
		var texture = load(random_card_path)
		if texture:
			card_sprite.texture = texture
			
			current_card_value = _extract_card_value(random_card_path)
			print("Changed to card: ", random_card_path, " (", suit, ", Value: ", current_card_value, ")")
			button.visible = false
			button2.visible = false
			
			if suit == "Hearts" or suit == "Diamonds":
				_end_game()
				return
			
			GameState.win = 0
			var win = int(betValue.text)
			GameState.win = GameState.win + win
			winValue.text = str(GameState.win)
			
			$"../cardsfx2".play()
			
			next1.visible = true
			next2.visible = true
			btnCashOut.visible = true
			
			_store_card_value_for_next_scene()
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")

func _store_card_value_for_next_scene():
	GameState.previous_card_value = current_card_value
	print(current_card_value)

func _end_game():
	AudioPlayer.play_lose_sound()
	button.visible = false
	button2.visible = false
	restart.visible = true
	btnCashOut.visible = false
	print("Game Over! Wrong choice!")
	
func on_restart_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().change_scene_to_file("res://menu.tscn")
