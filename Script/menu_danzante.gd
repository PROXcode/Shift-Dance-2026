extends Sprite2D

# Copyright (c) 2026 PROXgames. All Rights Reserved.
# Visit: https://prox-games.itch.io/shift-dance

@export var music_player: Node
@export var sync_to_music_bpm: bool = false
@export var bpm: float = 140.0
@export var bob_speed: float = 5.5
@export_range(0.0, 0.5, 0.005) var pulse_amount: float = 0.06
@export_range(0.1, 3.0, 0.05) var pulse_intensity: float = 1.0
@export var center_pivot: bool = true

var _base_scale: Vector2 = Vector2.ONE
var _pulse_time: float = 0.0
var _last_music_time: float = -1.0

func _ready() -> void:
	_base_scale = scale


func _process(delta: float) -> void:
	if delta <= 0.0:
		return

	var step: float = 0.0
	if sync_to_music_bpm and bpm > 0.0:
		var beat_duration: float = 60.0 / bpm
		var song_time: float = _get_music_time()
		var dt_song: float = delta
		if _last_music_time >= 0.0 and song_time >= _last_music_time:
			dt_song = minf(song_time - _last_music_time, 0.05)
		_last_music_time = song_time
		step = (dt_song / beat_duration) * TAU
	else:
		_last_music_time = -1.0
		step = delta * bob_speed

	_pulse_time += step
	var forward_wave: float = absf(sin(_pulse_time)) * pulse_intensity
	var delta_scale: float = forward_wave * pulse_amount
	scale = _base_scale + Vector2(delta_scale, delta_scale)

func _get_music_time() -> float:
	if music_player != null and is_instance_valid(music_player):
		var playing_val: Variant = music_player.get("playing")
		var is_playing: bool = bool(playing_val) if playing_val is bool else false
		if is_playing and music_player.has_method("get_playback_position"):
			var t: float = float(music_player.call("get_playback_position")) + AudioServer.get_time_since_last_mix()
			return maxf(0.0, t - AudioServer.get_output_latency())
	return float(Time.get_ticks_msec()) * 0.001
