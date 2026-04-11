extends Node2D

@onready var card_sprite = $Card4
@onready var btn_h = $"../btnH"
@onready var btn_d = $"../btnD"
@onready var btn_s = $"../btnS"
@onready var btn_c = $"../btnC"
@onready var betValue = $"../HBox/lblBet"
@onready var winValue = $"../HBox2/lblWin"
@onready var restart = $"../btnRestart"
@onready var btnCashOut = $"../btnCashOut"
@onready var btnNew = $"../btnRestart2"

var card_fronts_folder = "res://assets/Cards (large)/"
var available_card_fronts = []
var current_card_value = 0 

func _ready():
	
	btn_d.pressed.connect(_on_button_pressed)
	btn_c.pressed.connect(_on_button_pressed2)
	btn_s.pressed.connect(_on_button_pressed3)
	btn_h.pressed.connect(_on_button_pressed4)
	#btnCashOut.pressed.connect(on_cashout_pressed)
	btnNew.pressed.connect(on_new_pressed)
	
	
	_load_card_fronts()

func _load_card_fronts():
	var dir = DirAccess.open(card_fronts_folder)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if not dir.current_is_dir() and file_name.ends_with(".png"):
				var texture_path = card_fronts_folder + file_name
				available_card_fronts.append(texture_path)
			file_name = dir.get_next()
		dir.list_dir_end()
		
		print("Loaded ", available_card_fronts.size(), " card fronts")
		_setup_fallback_cards()
	else:
		print("Error: Could not access directory ", card_fronts_folder)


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
	
	$"../cardsfx2".play()
	
	btn_c.visible = false
	btn_s.visible = false
	btn_h.visible = false
	btn_d.visible = false
	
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
			
			if suit == "Spades" or suit == "Clubs" or suit == "Hearts":
				_end_game()
				return
				
			AudioPlayer.play_win_sound()
			btnNew.visible = true
			var win = int(betValue.text)
			var win2 =  GameState.win + GameState.win
			GameState.win += win2 
			winValue.text = str(GameState.win)
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")

func _on_button_pressed2():
	
	$"../cardsfx2".play()
	
	btn_c.visible = false
	btn_s.visible = false
	btn_h.visible = false
	btn_d.visible = false
	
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
			
			
			if suit == "Hearts" or suit == "Diamonds" or suit=="Spades":
				_end_game()
				return
				
			AudioPlayer.play_win_sound()
			btnNew.visible = true
			var win = int(betValue.text)
			var win2 =  GameState.win + GameState.win
			GameState.win += win2 
			winValue.text = str(GameState.win)
			
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")
		
func _on_button_pressed3():
	
	$"../cardsfx2".play()
	
	btn_c.visible = false
	btn_s.visible = false
	btn_h.visible = false
	btn_d.visible = false
	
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
			
			
			if suit == "Hearts" or suit == "Diamonds" or suit=="Clubs":
				_end_game()
				return
				
			AudioPlayer.play_win_sound()
			btnNew.visible = true
			var win = int(betValue.text)
			var win2 =  GameState.win + GameState.win
			GameState.win += win2 
			winValue.text = str(GameState.win)
			
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")
		
func _on_button_pressed4():
	
	$"../cardsfx2".play()
	
	btn_c.visible = false
	btn_s.visible = false
	btn_h.visible = false
	btn_d.visible = false
	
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
			
			
			if suit == "Clubs" or suit == "Diamonds" or suit == "Spades":
				_end_game()
				return
				
			AudioPlayer.play_win_sound()
			btnNew.visible = true
			var win = int(betValue.text)
			var win2 =  GameState.win * 5
			GameState.win += win2 
			winValue.text = str(GameState.win)
			
		else:
			print("Error: Could not load texture from ", random_card_path)
	else:
		print("No card fronts available")

func on_cashout_pressed():
	var cash = GameState.win
	print("Before3: "+str(GameState.money))
	GameState.money += cash
	print("After3: "+str(GameState.money))
	#get_tree().change_scene_to_file("res://menu.tscn")
	
	
func on_new_pressed():
	AudioPlayer.play_cash_sound()
	var cash = GameState.win
	print("Before: "+str(GameState.money))
	GameState.money += cash
	print("After: "+str(GameState.money))
	get_tree().change_scene_to_file("res://menu.tscn")

func _end_game():
	AudioPlayer.play_lose_sound()
	btn_c.visible = false
	btn_s.visible = false
	btn_h.visible = false
	btn_d.visible = false
	restart.visible = true
	btnCashOut.visible = false
	print("Game Over! Wrong choice!")
	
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

func on_restart_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")
	


	
