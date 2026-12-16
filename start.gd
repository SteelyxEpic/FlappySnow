extends Node2D


func _ready() -> void:
	$Button2.pressed.connect(get_tree().quit)
	$Button.pressed.connect(get_tree().change_scene_to_file.bind("res://main.tscn"))
	
