extends Control

@export var target_scene_path: String = "res://scenes/levels/base_lobby.tscn"

@onready var video_player: VideoStreamPlayer = get_node_or_null("VideoStreamPlayer")

var _progress: Array = []
var _is_done: bool = false

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)

	if is_instance_valid(video_player):
		video_player.set_anchors_preset(Control.PRESET_FULL_RECT)
		video_player.expand = true
		video_player.loop = true
		if video_player.stream == null:
			push_error("Stream pada VideoStreamPlayer masih kosong! Masukkan file .ogv.")
		elif not video_player.is_playing():
			video_player.play()
	else:
		push_error("Node VideoStreamPlayer tidak ditemukan di LoadingScreen!")

	if target_scene_path == "" or not ResourceLoader.exists(target_scene_path):
		push_error("Target scene tidak ditemukan: " + target_scene_path)
		return

	ResourceLoader.load_threaded_request(target_scene_path)

func _process(_delta: float) -> void:
	if _is_done:
		return

	var status := ResourceLoader.load_threaded_get_status(target_scene_path, _progress)

	if status == ResourceLoader.THREAD_LOAD_LOADED:
		_is_done = true
		if is_instance_valid(video_player) and video_player.is_playing():
			video_player.stop()

		var packed_scene := ResourceLoader.load_threaded_get(target_scene_path) as PackedScene
		if packed_scene:
			get_tree().change_scene_to_packed(packed_scene)

	elif status == ResourceLoader.THREAD_LOAD_FAILED or status == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		_is_done = true
		push_error("Gagal memuat scene: " + target_scene_path)
