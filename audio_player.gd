extends AudioStreamPlayer

const music = preload("res://assets/music/Royal Flush Blues.mp3")

func play_music(music: AudioStream, volume = -6.0):
	if stream == music:
		return
		
	stream = music
	volume_db = volume
	play()
	
func play_music_scene():
	play_music(music)
	
func play_bet_sound():
	$Pbet.play()
	
func play_button_sfx():
	$button.play()
	
func play_cash_sound():
	$cashsfx.play()

func play_lose_sound():
	$lose.play()
	
func play_win_sound():
	$win.play()
