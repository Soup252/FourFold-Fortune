extends Control



func _ready():
	
	$btnback.pressed.connect(on_back_pressed)


func on_back_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().change_scene_to_file("res://start.tscn")
