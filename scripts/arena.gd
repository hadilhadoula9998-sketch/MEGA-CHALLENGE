extends Node3D

@export var round_seconds: float = 90.0
var time_left: float
var round_finished := false
var timer_label: Label
var status_label: Label
var player: CharacterBody3D

func _ready() -> void:
    time_left = round_seconds
    player = get_node_or_null("Player") as CharacterBody3D
    _build_goal_zone()
    _build_round_hud()
    if DisplayServer.is_touchscreen_available():
        _build_touch_controls()

func _process(delta: float) -> void:
    if round_finished:
        return
    time_left = maxf(0.0, time_left - delta)
    if is_instance_valid(timer_label):
        timer_label.text = "الوقت المتبقي: %02d:%02d" % [int(time_left) / 60, int(time_left) % 60]
    if time_left <= 0.0:
        _finish_round(false)

func _build_goal_zone() -> void:
    var goal := Area3D.new()
    goal.name = "FinishZone"
    goal.position = Vector3(0, 1.0, -9.0)
    add_child(goal)

    var shape_node := CollisionShape3D.new()
    var shape := CylinderShape3D.new()
    shape.radius = 1.6
    shape.height = 2.2
    shape_node.shape = shape
    goal.add_child(shape_node)
    goal.body_entered.connect(_on_finish_zone_body_entered)

    var marker := MeshInstance3D.new()
    marker.name = "GoalMarker"
    marker.position = Vector3(0, -0.88, 0)
    var cylinder := CylinderMesh.new()
    cylinder.top_radius = 1.6
    cylinder.bottom_radius = 1.6
    cylinder.height = 0.12
    marker.mesh = cylinder
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.12, 0.85, 0.35, 0.8)
    material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    marker.material_override = material
    goal.add_child(marker)

func _on_finish_zone_body_entered(body: Node3D) -> void:
    if not round_finished and body == player:
        _finish_round(true)

func _finish_round(won: bool) -> void:
    round_finished = true
    if is_instance_valid(status_label):
        status_label.text = "فزت! وصلت إلى منطقة النهاية." if won else "انتهى الوقت! حاول مرة أخرى."
    if is_instance_valid(player):
        player.set_physics_process(false)
    _release_all_actions()

func _build_round_hud() -> void:
    var layer := CanvasLayer.new()
    layer.name = "RuntimeHUD"
    add_child(layer)

    timer_label = Label.new()
    timer_label.position = Vector2(24, 22)
    timer_label.add_theme_font_size_override("font_size", 24)
    timer_label.text = "الوقت المتبقي: 01:30"
    layer.add_child(timer_label)

    status_label = Label.new()
    status_label.position = Vector2(24, 58)
    status_label.text = "التحدي: أصل إلى المنطقة الخضراء قبل انتهاء الوقت!"
    status_label.add_theme_font_size_override("font_size", 18)
    layer.add_child(status_label)

func _build_touch_controls() -> void:
    var layer := CanvasLayer.new()
    layer.name = "TouchControls"
    add_child(layer)

    _add_touch_button(layer, "▲", Vector2(-190, -180), "move_forward")
    _add_touch_button(layer, "▼", Vector2(-190, -75), "move_back")
    _add_touch_button(layer, "◀", Vector2(-295, -128), "move_left")
    _add_touch_button(layer, "▶", Vector2(-85, -128), "move_right")
    _add_touch_button(layer, "قفز", Vector2(-150, -285), "jump", Vector2(130, 76))

func _add_touch_button(parent: Node, caption: String, offset: Vector2, action: String, button_size: Vector2 = Vector2(92, 92)) -> void:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = button_size
    button.position = Vector2(get_viewport().get_visible_rect().size.x, get_viewport().get_visible_rect().size.y) + offset
    button.add_theme_font_size_override("font_size", 25)
    button.modulate = Color(1, 1, 1, 0.82)
    parent.add_child(button)
    button.button_down.connect(_press_action.bind(action))
    button.button_up.connect(_release_action.bind(action))

func _press_action(action: String) -> void:
    if not round_finished:
        Input.action_press(action)

func _release_action(action: String) -> void:
    Input.action_release(action)

func _release_all_actions() -> void:
    for action in ["move_forward", "move_back", "move_left", "move_right", "jump"]:
        Input.action_release(action)
