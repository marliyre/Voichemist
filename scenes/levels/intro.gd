extends Control

@onready var video_player: VideoStreamPlayer = get_node_or_null("VideoStreamPlayer")
@export var next_scene_path: String = "res://scenes/levels/pressed_screen.tscn"

var _is_switching: bool = false

func _ready() -> void:
	set_process_input(true)
	if is_instance_valid(video_player):
		video_player.finished.connect(_go_to_next_scene)
		if not video_player.is_playing():
			video_player.play()

func _input(event: InputEvent) -> void:
	if _is_switching:
		return
	if event is InputEventMouseButton and event.pressed:
		get_viewport().set_input_as_handled()
		_go_to_next_scene()

func _unhandled_input(event: InputEvent) -> void:
	if _is_switching:
		return
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel"):
		_go_to_next_scene()

func _go_to_next_scene() -> void:
	if _is_switching:
		return
	_is_switching = true
	if is_instance_valid(video_player) and video_player.is_playing():
		video_player.stop()
	get_tree().change_scene_to_file(next_scene_path)
