extends CharacterBody3D

@export var move_speed: float = 2.4
@export var change_direction_seconds: float = 2.0
var direction := Vector3.ZERO
var timer := 0.0
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
    timer -= delta
    if timer <= 0.0:
        timer = change_direction_seconds
        var angle := randf_range(0.0, TAU)
        direction = Vector3(cos(angle), 0.0, sin(angle))

    if not is_on_floor():
        velocity.y -= gravity * delta

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed
    move_and_slide()
