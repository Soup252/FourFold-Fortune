extends Node

var previous_card_value: int = 0
var sec_card_value: int = 0
var bet: int = 0
var win: int = 0
var money: int = 7500

func new_game():
	get_tree().reload_current_scene()
