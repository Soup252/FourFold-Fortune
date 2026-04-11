extends Control

@onready var money = $lblMoney
@onready var btn100 = $btn100
@onready var btn500 = $btn500
@onready var btn1000 = $btn1000
@onready var All = $btnAll
@onready var lblbet = $lblBet
@onready var lblError = $lblError
@onready var lblMoney =$lblMoney
@onready var errorSound = $error

var bet = 0
var value = 3000
#var value2 = 0


func _ready():
	
	print(GameState.bet)
	print("GameMoney " +str(GameState.money))
	
	#GameState.money = value
	
	
	money.text = str(GameState.money)
	print("Money is "+ money.text)
	
	
	$lblError.visible = false
	btn100.pressed.connect(on_100_pressed)
	btn500.pressed.connect(on_500_pressed)
	btn1000.pressed.connect(on_1000_pressed)
	All.pressed.connect(on_all_pressed)
	$btnPlaceBet.pressed.connect(_on_placebet_pressed)
	$btnback.pressed.connect(on_back_pressed)
	

func on_100_pressed():
	AudioPlayer.play_button_sfx()
	bet = 100
	lblbet.text = str(bet)
	store_bet_amount()
	
func on_500_pressed():
	AudioPlayer.play_button_sfx()
	bet = 500
	lblbet.text = str(bet)
	store_bet_amount()
	
func on_1000_pressed():
	AudioPlayer.play_button_sfx()
	bet = 1000
	lblbet.text = str(bet)
	store_bet_amount()
	
func on_all_pressed():
	AudioPlayer.play_button_sfx()
	bet = int(money.text)
	lblbet.text = str(bet)
	store_bet_amount()
	
func store_bet_amount():
	GameState.bet = bet
	print(bet)

func _on_placebet_pressed():
	
	print(str(GameState.bet)+" > "+str(GameState.money))
	
	if int(lblbet.text) == 0:
		errorSound.play()
		$lblError.visible = true
		
	elif int(lblMoney.text) == 0 or int(lblbet.text) > int(lblMoney.text):
		errorSound.play()
		$lblError.visible = true
		lblError.text = "How you gonna play if you broke??"
		
	else:
		
		GameState.money -= GameState.bet
		AudioPlayer.play_bet_sound()
		get_tree().change_scene_to_file("res://main.tscn")
		
func on_back_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().change_scene_to_file("res://start.tscn")
	
