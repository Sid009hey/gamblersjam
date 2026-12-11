extends Node2D

func _ready() -> void:
	await get_tree().create_timer(12).timeout
	
	Global.resetvalsround()
	get_tree().change_scene_to_file("res://blackscenes/black_scn_generic.tscn")
	
