extends Node2D


@export var harga = 1
@onready var label: Label = $Label


func _on_button_2_pressed() -> void:
	harga -= 1


func _on_button_pressed() -> void:
	harga += 1


func _physics_process(delta: float) -> void:
	label.text = "Prices :" + str(harga)
