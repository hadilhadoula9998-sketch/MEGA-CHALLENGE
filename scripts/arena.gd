extends Node3D

@export var round_seconds: float = 90.0
var time_left: float

func _ready() -> void:
    time_left = round_seconds

func _process(delta: float) -> void:
    time_left = maxf(0.0, time_left - delta)
