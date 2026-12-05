extends Control

@export var next_scene_path: String = "res://scenes/levels/main_menu.tscn"
@onready var prompt_label: Label = get_node_or_null("Label")

var _is_entering: bool = false
var _elapsed: float = 0.0

func _ready() -> void:
	set_process(true)
	set_process_unhandled_input(true)

func _process(delta: float) -> void:
	if _is_entering or not is_instance_valid(prompt_label):
		return
	_elapsed += delta
	var alpha = 0.35 + 0.65 * abs(sin(_elapsed * 3.0))
	prompt_label.modulate.a = alpha

func _unhandled_input(event: InputEvent) -> void:
	if _is_entering:
		return
	var triggered := false
	if event is InputEventKey and event.pressed and not event.echo:
		triggered = true
	elif event is InputEventMouseButton and event.pressed:
		triggered = true
	elif event is InputEventScreenTouch and event.pressed:
		triggered = true

	if triggered:
		_is_entering = true
		if is_instance_valid(prompt_label):
			prompt_label.modulate.a = 1.0
		get_tree().change_scene_to_file(next_scene_path)
