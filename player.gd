extends Node2D


@export var coins = 1
var update_coin = 100
@export var coin_per_sec = 0
@onready var label: Label = $Label
@onready var button: Button = $"../upgrade_crpd"



func _ready() -> void:
	coin_rpm()

func coin_rpm():
	print("Coins :", coins)
	label.text = "Coins :" + str(coins)
	button.text = str(update_coin)

func _on_timer_timeout() -> void:
	coins += coin_per_sec
	coin_rpm()

func _on_button_pressed() -> void:
	if coins >= update_coin:
		coins -= update_coin
		coin_per_sec += 1
		update_coin += 100
	else:
		print("not enough coin, need ", update_coin, " coin")
