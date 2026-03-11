extends CharacterBody2D

@export var speed = 100
@onready var player: Node2D = $"../player"
@onready var price: Node2D = $"../price"




func _physics_process(delta: float) -> void:
	velocity.x= speed
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	speed = 0
	await get_tree().create_timer(1).timeout
	player.coins += price.harga
	speed = 100



func _on_exit_area_entered(area: Area2D) -> void:
	print("npc hilang")
	queue_free()
