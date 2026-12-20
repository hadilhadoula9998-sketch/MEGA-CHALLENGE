extends Control

func _ready() -> void:
    $SoloButton.pressed.connect(_start_solo)

func _start_solo() -> void:
    get_tree().change_scene_to_file("res://scenes/arena.tscn")
