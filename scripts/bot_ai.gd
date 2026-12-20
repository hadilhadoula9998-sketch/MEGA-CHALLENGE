extends CharacterBody3D

@export var move_speed: float = 3.1
@export var jump_velocity: float = 5.2
@export var lane_x: float = 0.0
@export var finish_z: float = -9.0

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var jump_cooldown := 0.0

func _ready() -> void:
    # Keep each rival in a predictable lane while heading for the finish.
    if is_zero_approx(lane_x):
        lane_x = global_position.x

func _physics_process(delta: float) -> void:
    jump_cooldown = maxf(0.0, jump_cooldown - delta)

    if not is_on_floor():
        velocity.y -= gravity * delta

    var remaining := finish_z - global_position.z
    if remaining < -0.25:
        velocity.x = move_toward(velocity.x, 0.0, move_speed * delta * 2.0)
        velocity.z = move_toward(velocity.z, 0.0, move_speed * delta * 2.0)
    else:
        var lane_error := lane_x - global_position.x
        velocity.x = clampf(lane_error * 1.8, -move_speed * 0.65, move_speed * 0.65)
        velocity.z = -move_speed

        # Timed jumps clear the two low barriers on the course.
        var obstacle_ahead := absf(global_position.z - (-2.15)) < 0.65 or absf(global_position.z - (-5.15)) < 0.65
        if obstacle_ahead and is_on_floor() and jump_cooldown <= 0.0:
            velocity.y = jump_velocity
            jump_cooldown = 1.0

    move_and_slide()
