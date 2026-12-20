extends Node3D

@export var round_seconds: float = 90.0
var time_left: float
var round_finished := false
var timer_label: Label
var status_label: Label

func _ready() -> void:
    time_left = round_seconds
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
        round_finished = true
        if is_instance_valid(status_label):
            status_label.text = "انتهى الوقت! أحسنت المشاركة."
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
    status_label.text = "التحدي: تحرّك في الساحة وتجنب الخروج منها"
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

func _add_touch_button(parent: Control, caption: String, offset: Vector2, action: String, button_size: Vector2 = Vector2(92, 92)) -> void:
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
    Input.action_press(action)

func _release_action(action: String) -> void:
    Input.action_release(action)

func _release_all_actions() -> void:
    for action in ["move_forward", "move_back", "move_left", "move_right", "jump"]:
        Input.action_release(action)
