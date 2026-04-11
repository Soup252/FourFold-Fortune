extends Control




func _ready():
	AudioPlayer.play_music_scene()
	$Button.pressed.connect(on_start_pressed)
	$Button3.pressed.connect(on_quit_pressed)
	$Button2.pressed.connect(on_how_pressed)
	
	
func on_start_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().change_scene_to_file("res://menu.tscn")

func on_how_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().change_scene_to_file("res://control.tscn")

func on_quit_pressed():
	AudioPlayer.play_button_sfx()
	get_tree().quit()
