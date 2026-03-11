extends Node2D



var npc = preload("res://npc.tscn")

func _on_exit_area_entered(area: Area2D) -> void:
	var npcs = npc.instantiate()
	add_child(npcs)
