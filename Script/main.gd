extends Node2D

# Copyright (c) 2026 PROXgames. All Rights Reserved.
# Visit: https://prox-games.itch.io/shift-dance

@export_group("Fila e Ancoraggi")
@export var move_duration: float = 0.25
@export var use_anchor_slots: bool = true
@export var min_gap: float = 12.0
@export var swap_transition_type: Tween.TransitionType = Tween.TRANS_QUAD
@export var swap_ease_type: Tween.EaseType = Tween.EASE_OUT
@export_range(0.2, 3.0, 0.05) var retreat_speed_multiplier: float = 0.85

@export_group("Input Mobile (Swipe)")
@export var swipe_enabled: bool = true
@export_range(10.0, 250.0, 5.0) var swipe_min_distance: float = 45.0
@export var swipe_trigger_on_drag: bool = true

@export_group("Feedback Freccia Player")
@export var player_feedback_enabled: bool = true
@export_range(0.05, 1.0, 0.01) var player_feedback_duration: float = 0.22
@export_range(1.0, 3.0, 0.05) var player_feedback_scale_mult: float = 1.35
@export var player_feedback_rise_y: float = 14.0

@export_group("Ingresso nel Bagno, Restart e Livello")
@export var enter_bathroom_duration: float = 0.65
@export var bathroom_offset_x: float = 15.0
@export var bathroom_ease_type: Tween.EaseType = Tween.EASE_IN_OUT
@export var bathroom_dance_enabled: bool = true
@export var bathroom_squash_amount: float = 0.045
@export_range(0.1, 3.0, 0.05) var bathroom_dance_intensity: float = 1.0
@export var restart_button: TouchScreenButton
@export var show_restart_on_win: bool = true
@export var level_label: Label
@export var starting_level: int = 1
@export var level_text_format: String = "Level %02d"

@export_group("Ballo Persone Fondo")
@export var background_people_node: Node2D
@export var background_dance_enabled: bool = true
@export var background_squash_amount: float = 0.012
@export_range(0.1, 3.0, 0.05) var background_dance_intensity: float = 0.65
@export var background_phase_offset: float = 0.5

@export_group("Pulse Camera2D")
@export var camera_node: Camera2D
@export var camera_zoom_pulse_enabled: bool = true
@export_range(0.0, 0.35, 0.005) var camera_zoom_pulse_amount: float = 0.025
@export_range(0.1, 3.0, 0.05) var camera_zoom_pulse_intensity: float = 1.0
@export_range(0.0, 2.0, 0.05) var camera_follow_player_strength: float = 0.65

@export_group("Fine Musica (Tempo Scaduto e Fuga)")
@export var poop_bubble_node: Node2D
@export var show_restart_on_timeout: bool = true
@export_range(0.0, 5.0, 0.05) var timeout_flee_delay: float = 1.0
@export_range(0.2, 4.0, 0.05) var npc_flee_duration: float = 0.85
@export var npc_flee_jump_height: float = 95.0
@export var npc_flee_spin_deg: float = 540.0
@export var screen_exit_margin: float = 260.0

@export_group("Effetti Sonori (OK / Error)")
@export var ok_audio_player: AudioStreamPlayer2D
@export var error_audio_player: AudioStreamPlayer2D

@export_group("Progressione Difficoltà a Ogni Vittoria")
@export var difficulty_scaling_enabled: bool = true
@export var difficulty_music_pitch_multiplier: float = 1.2
@export var max_music_pitch_scale: float = 2.0
@export var level_pitch_multipliers: Array[float] = []
@export_range(0.0, 3.0, 0.05) var arrow_speed_scale_with_level: float = 1.0
@export var difficulty_bob_speed_step: float = 0.45
@export var difficulty_bpm_step: float = 6.0
@export_range(0.5, 1.0, 0.01) var difficulty_turn_interval_scale: float = 0.90
@export_range(0.5, 1.0, 0.01) var difficulty_turn_duration_scale: float = 0.92
@export_range(0.0, 0.25, 0.01) var difficulty_look_back_chance_step: float = 0.04
@export var min_allowed_turn_interval: float = 0.45
@export var min_allowed_turn_duration: float = 0.25
@export var max_allowed_look_back_chance: float = 0.85

@export_group("Animazione a Tempo di Musica")
@export var music_player: Node
@export var sync_to_music_bpm: bool = false
@export var bpm: float = 140.0
@export var dance_bob_enabled: bool = true
@export var dance_bob_speed: float = 5.5
@export var head_bob_angle_deg: float = 4.5
@export var body_squash_amount: float = 0.035
@export var dance_phase_step: float = 0.7
@export_range(0.005, 0.2, 0.005) var max_delta_step: float = 0.05

@export_group("Rallentamenti Ballo")
@export var dance_slowdown_enabled: bool = true
@export var dance_slowdown_min_interval: float = 1.6
@export var dance_slowdown_max_interval: float = 4.5
@export_range(0.0, 1.0, 0.05) var dance_slowdown_chance: float = 0.4
@export var dance_slowdown_duration_min: float = 0.45
@export var dance_slowdown_duration_max: float = 1.25
@export_range(0.05, 1.0, 0.05) var dance_slow_speed_factor: float = 0.45
@export_range(1.0, 25.0, 0.5) var dance_slow_blend_speed: float = 8.0

@export_group("Intensità Casuali per Personaggio")
@export var random_intensity_enabled: bool = true
@export_range(0.1, 3.0, 0.05) var min_character_intensity: float = 0.45
@export_range(0.1, 3.5, 0.05) var max_character_intensity: float = 1.65
@export var reroll_intensity_each_beat: bool = false

@export_group("Sguardi NPC, Frecce e Conversione Testa")
@export var min_turn_interval: float = 1.2
@export var max_turn_interval: float = 3.2
@export_range(0.0, 1.0, 0.05) var look_back_chance: float = 0.45
@export var head_turn_min_duration: float = 0.45
@export var head_turn_max_duration: float = 1.15
@export var head_flip_anim_duration: float = 0.16
@export var npc_head_flip_ease: Tween.EaseType = Tween.EASE_OUT
@export_range(0.0, 0.6, 0.01) var coyote_time_after_turn_back: float = 0.14
@export var wrong_arrow_triggers_catch: bool = true
@export var arrow_1_up_path: String = "res://Asset_grafici/Freccia_Su.png"
@export var arrow_2_right_path: String = "res://Asset_grafici/Freccia_Destra.png"
@export var arrow_3_down_path: String = "res://Asset_grafici/Freccia_Giu.png"
@export var arrow_4_left_path: String = "res://Asset_grafici/Freccia_Sinistra.png"
@export var arrow_1_up_texture: Texture2D
@export var arrow_2_right_texture: Texture2D
@export var arrow_3_down_texture: Texture2D
@export var arrow_4_left_texture: Texture2D

@export_group("Reazione di Rabbia (NPC)")
@export var angry_shake_duration: float = 0.75
@export var angry_shake_x: float = 6.0
@export var angry_shake_rot_deg: float = 3.5
@export var angry_shake_frequency: float = 18.0

@export_group("Reazione del Player (Errore e Ritiro)")
@export var player_error_head_duration: float = 1.0
@export var player_retreat_shake_x: float = 5.0
@export var player_retreat_shake_rot_deg: float = 3.0
@export var player_retreat_shake_frequency: float = 14.0
@export var player_retreat_pushback: float = 0.35

@onready var _bathroom: Node2D = $Cesso if has_node("Cesso") else null
@onready var _player_body: Node2D = $PlayerCorpo if has_node("PlayerCorpo") else null
@onready var _default_bg_people: Node2D = $Fondo/PersoneFondo if has_node("Fondo/PersoneFondo") else null
@onready var _default_camera: Camera2D = $Camera2D if has_node("Camera2D") else null
@onready var _default_restart_button: TouchScreenButton = $Restart if has_node("Restart") else null
@onready var _default_level_label: Label = $Level if has_node("Level") else null
@onready var _default_ok_audio: AudioStreamPlayer2D = $Ok if has_node("Ok") else null
@onready var _default_error_audio: AudioStreamPlayer2D = $Error if has_node("Error") else null
@export_file("*.tscn") var menu_scene_path: String = "res://Livelli/Menu.tscn"
@onready var queue_bodies: Array[Node2D] = _build_initial_queue_bodies()

var _initial_queue_bodies: Array[Node2D] = []
var _slot_anchor_x: Array[float] = []
var _body_base_positions_x: Dictionary = {}
var _bathroom_base_scale_y: float = 1.0
var _bathroom_base_pos_y: float = 0.0
var _bathroom_bob_time: float = 0.0
var _bathroom_dance_active: bool = false

var _bg_people_base_scale_y: float = 1.0
var _bg_people_bob_time: float = 0.0

var _camera_base_zoom: Vector2 = Vector2.ONE
var _camera_base_position: Vector2 = Vector2.ZERO
var _camera_base_global_position: Vector2 = Vector2.ZERO
var _camera_pulse_time: float = 0.0

var _base_dance_bob_enabled: bool = true
var _base_dance_bob_speed: float = 5.5
var _base_bpm: float = 140.0
var _base_music_pitch_scale: float = 1.0
var _base_min_turn_interval: float = 1.2
var _base_max_turn_interval: float = 3.2
var _base_head_turn_min_duration: float = 0.45
var _base_head_turn_max_duration: float = 1.15
var _base_look_back_chance: float = 0.45

var _completed_wins: int = 0
var _current_level: int = 1
var _level_seed: int = 0
var _player_index: int = 0
var _is_moving: bool = false
var _is_caught: bool = false
var _has_entered_bathroom: bool = false
var _is_time_out: bool = false
var _music_was_playing: bool = false
var _timeout_sequence_token: int = 0
var _flee_tweens: Array[Tween] = []

var _swipe_active: bool = false
var _swipe_touch_index: int = -1
var _swipe_start_pos: Vector2 = Vector2.ZERO
var _swipe_triggered: bool = false

var _player_feedback_arrow: Node2D = null
var _player_feedback_base_scale: Vector2 = Vector2.ONE
var _player_feedback_base_pos: Vector2 = Vector2.ZERO
var _player_feedback_base_alpha: float = 1.0
var _player_feedback_tween: Tween = null

var _head_nodes: Array[Node2D] = []
var _head_base_rotations: Array[float] = []
var _head_owner_bodies: Array[Node2D] = []
var _body_base_scales_x: Dictionary = {}
var _body_base_scales_y: Dictionary = {}
var _body_base_positions_y: Dictionary = {}
var _error_head_token: int = 0

var _body_bob_times: Dictionary = {}
var _body_speed_mults: Dictionary = {}
var _body_slow_timers: Dictionary = {}
var _body_is_slowed: Dictionary = {}
var _character_intensities: Dictionary = {}

var _npc_rngs: Dictionary = {}
var _npc_seed_counters: Dictionary = {}

var _last_beat_index: int = -1
var _last_music_time: float = -1.0

const ROLL_TO_DIR: Dictionary = {
	1: "up",
	2: "right",
	3: "down",
	4: "left"
}

var _arrow_textures: Dictionary = {}
var _npc_heads: Dictionary = {}
var _player_heads: Dictionary = {}
var _angry_state: Dictionary = {}

func _build_initial_queue_bodies() -> Array[Node2D]:
	var result: Array[Node2D] = []
	var candidate_names: Array[String] = [
		"PlayerCorpo",
		"PiccoloCorpo",
		"MollaCorpo",
		"GiraffaCorpo",
		"FormicaCorpo",
		"FantasminoCorpo",
		"ElefanteCorpo"
	]
	for node_name in candidate_names:
		if has_node(node_name):
			var n2d := get_node(node_name) as Node2D
			if n2d != null:
				result.append(n2d)
	return result

func _ready() -> void:
	_save_base_difficulty_values()
	_current_level = maxi(1, starting_level)
	_initial_queue_bodies = queue_bodies.duplicate()
	_reseed_all_for_level()
	_load_arrow_textures()
	_collect_slot_anchors()
	_collect_bathroom_transforms()
	_collect_background_people_transforms()
	_collect_camera_transforms()
	_setup_heads()
	_collect_body_transforms()
	_init_dance_states()
	_roll_character_intensities()
	_setup_poop_bubble()
	_setup_restart_button()
	_connect_music_finished_signal()
	_update_level_label()
	_sync_music_playing_state()

func _connect_music_finished_signal() -> void:
	if music_player != null and is_instance_valid(music_player):
		if music_player.has_signal("finished") and not music_player.is_connected("finished", _on_music_finished_signal):
			music_player.connect("finished", _on_music_finished_signal)

func _on_music_finished_signal() -> void:
	_trigger_music_timeout()

func _clamp_delta(delta: float) -> float:
	if delta <= 0.0:
		return 0.0
	return minf(delta, max_delta_step)

func _reseed_all_for_level() -> void:
	randomize()
	var base_rand: int = int(randi())
	var usec_now: int = int(Time.get_ticks_usec())
	var msec_now: int = int(Time.get_ticks_msec())
	_level_seed = int(
		wrapi(
			usec_now
			^ (msec_now * 1664525)
			^ (_current_level * 22695477)
			^ base_rand,
			1,
			9223372036854775806
		)
	)
	seed(_level_seed)
	_init_character_rngs()

func _init_character_rngs() -> void:
	_npc_rngs.clear()
	_npc_seed_counters.clear()
	for body in queue_bodies:
		if body != null and is_instance_valid(body):
			_allocate_new_seed_for_body(body)

func _allocate_new_seed_for_body(body: Node2D) -> RandomNumberGenerator:
	var rng: RandomNumberGenerator = _npc_rngs.get(body, null)
	if rng == null:
		rng = RandomNumberGenerator.new()
		_npc_rngs[body] = rng

	var step_count: int = int(_npc_seed_counters.get(body, 0)) + 1
	_npc_seed_counters[body] = step_count

	var body_id: int = body.get_instance_id() if (body != null and is_instance_valid(body)) else 0
	var fresh_rand: int = int(randi())
	var mixed_seed: int = int(
		wrapi(
			Time.get_ticks_usec()
			^ _level_seed
			^ (body_id * 1103515245)
			^ (step_count * 2654435761)
			^ (_current_level * 40503)
			^ fresh_rand,
			1,
			9223372036854775806
		)
	)
	rng.seed = mixed_seed
	return rng

func _save_base_difficulty_values() -> void:
	_base_dance_bob_enabled = dance_bob_enabled
	_base_dance_bob_speed = dance_bob_speed
	_base_bpm = bpm
	if music_player != null and is_instance_valid(music_player) and "pitch_scale" in music_player:
		_base_music_pitch_scale = float(music_player.get("pitch_scale"))
	else:
		_base_music_pitch_scale = 1.0
	_base_min_turn_interval = min_turn_interval
	_base_max_turn_interval = max_turn_interval
	_base_head_turn_min_duration = head_turn_min_duration
	_base_head_turn_max_duration = head_turn_max_duration
	_base_look_back_chance = look_back_chance

func _reset_difficulty_to_level_one() -> void:
	_current_level = maxi(1, starting_level)
	dance_bob_enabled = _base_dance_bob_enabled
	dance_bob_speed = _base_dance_bob_speed
	bpm = _base_bpm
	if music_player != null and is_instance_valid(music_player) and "pitch_scale" in music_player:
		music_player.set("pitch_scale", _base_music_pitch_scale)
	min_turn_interval = _base_min_turn_interval
	max_turn_interval = _base_max_turn_interval
	head_turn_min_duration = _base_head_turn_min_duration
	head_turn_max_duration = _base_head_turn_max_duration
	look_back_chance = _base_look_back_chance
	_update_level_label()

func _matches_poop_name(node_name: String) -> bool:
	var lower_name: String = node_name.to_lower()
	return (
		"cacca" in lower_name
		or "poop" in lower_name
		or "merda" in lower_name
		or "fumetto" in lower_name
		or "bubble" in lower_name
	)

func _get_poop_bubble() -> Node2D:
	if poop_bubble_node != null and is_instance_valid(poop_bubble_node):
		return poop_bubble_node

	for child in get_children():
		var n2d := child as Node2D
		if n2d != null and _matches_poop_name(n2d.name):
			poop_bubble_node = n2d
			return poop_bubble_node
		for grand_child in child.get_children():
			var gn2d := grand_child as Node2D
			if gn2d != null and _matches_poop_name(gn2d.name):
				poop_bubble_node = gn2d
				return poop_bubble_node

	return null

func _setup_poop_bubble() -> void:
	var bubble := _get_poop_bubble()
	if bubble != null and is_instance_valid(bubble):
		bubble.visible = false

func _set_poop_bubble_visible(is_vis: bool) -> void:
	var bubble := _get_poop_bubble()
	if bubble != null and is_instance_valid(bubble):
		if is_vis:
			var bathroom_z: int = _bathroom.z_index if (_bathroom != null and is_instance_valid(_bathroom)) else 10
			bubble.z_index = maxi(bubble.z_index, bathroom_z + 25)
		bubble.visible = is_vis

func _hide_player_feedback_arrow() -> void:
	if _player_feedback_tween != null and _player_feedback_tween.is_running():
		_player_feedback_tween.kill()
	_player_feedback_tween = null
	if _player_feedback_arrow != null and is_instance_valid(_player_feedback_arrow):
		_player_feedback_arrow.visible = false
		_player_feedback_arrow.scale = _player_feedback_base_scale
		_player_feedback_arrow.position = _player_feedback_base_pos
		var mod := _player_feedback_arrow.modulate
		mod.a = _player_feedback_base_alpha
		_player_feedback_arrow.modulate = mod

func _show_player_arrow_feedback(dir_key: String) -> void:
	if not player_feedback_enabled:
		return
	if _player_feedback_arrow == null or not is_instance_valid(_player_feedback_arrow):
		return

	if _player_feedback_tween != null and _player_feedback_tween.is_running():
		_player_feedback_tween.kill()

	_apply_arrow_texture(_player_feedback_arrow, dir_key)
	_player_feedback_arrow.scale = _player_feedback_base_scale
	_player_feedback_arrow.position = _player_feedback_base_pos
	var start_mod := _player_feedback_arrow.modulate
	start_mod.a = _player_feedback_base_alpha
	_player_feedback_arrow.modulate = start_mod
	_player_feedback_arrow.z_index = maxi(_player_feedback_arrow.z_index, 12)
	_player_feedback_arrow.visible = true

	var dur: float = maxf(0.05, player_feedback_duration)
	var target_scale: Vector2 = _player_feedback_base_scale * maxf(1.0, player_feedback_scale_mult)
	var target_pos: Vector2 = _player_feedback_base_pos + Vector2(0.0, -player_feedback_rise_y)

	var tw := create_tween().set_parallel(true)
	tw.tween_property(_player_feedback_arrow, "scale", target_scale, dur).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(_player_feedback_arrow, "position", target_pos, dur).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(_player_feedback_arrow, "modulate:a", 0.0, dur).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(_hide_player_feedback_arrow)
	_player_feedback_tween = tw

func _is_music_currently_playing() -> bool:
	if music_player != null and is_instance_valid(music_player):
		var val: Variant = music_player.get("playing")
		if val is bool:
			return bool(val)
	return false

func _sync_music_playing_state() -> void:
	_music_was_playing = _is_music_currently_playing()

func _check_music_finished() -> void:
	if _is_time_out or _has_entered_bathroom:
		_sync_music_playing_state()
		return

	var is_playing_now: bool = _is_music_currently_playing()
	if _music_was_playing and not is_playing_now:
		_trigger_music_timeout()
	_music_was_playing = is_playing_now

func _cancel_flee_tweens() -> void:
	for tw in _flee_tweens:
		if tw != null and tw.is_running():
			tw.kill()
	_flee_tweens.clear()

func _trigger_music_timeout() -> void:
	if _is_time_out or _has_entered_bathroom:
		return

	_timeout_sequence_token += 1
	var my_token: int = _timeout_sequence_token

	_is_time_out = true
	_is_caught = false
	_is_moving = false
	_bathroom_dance_active = false
	dance_bob_enabled = false
	_hide_all_npc_arrows(true)
	_hide_player_feedback_arrow()
	_reset_bodies_to_rest_pose()
	_set_player_error_face_persistent()
	_set_poop_bubble_visible(true)
	_play_error_sound()

	if timeout_flee_delay > 0.0:
		await get_tree().create_timer(timeout_flee_delay).timeout
		if my_token != _timeout_sequence_token or not _is_time_out:
			return

	_play_funny_npc_flee_away_from_player()

	if show_restart_on_timeout:
		_set_restart_button_visible(true)

func _play_funny_npc_flee_away_from_player() -> void:
	_cancel_flee_tweens()

	var player_x: float = _player_body.position.x if (_player_body != null and is_instance_valid(_player_body)) else 0.0
	var vp_rect: Rect2 = get_viewport_rect()
	var left_exit_x: float = vp_rect.position.x - screen_exit_margin
	var right_exit_x: float = vp_rect.position.x + vp_rect.size.x + screen_exit_margin

	var flee_idx: int = 0
	for body in queue_bodies:
		if body == null or not is_instance_valid(body):
			continue
		if body == _player_body:
			continue

		var flee_dir: float = -1.0 if body.position.x < player_x else 1.0
		if is_zero_approx(body.position.x - player_x):
			flee_dir = -1.0 if (flee_idx % 2 == 0) else 1.0

		var target_x: float = left_exit_x if flee_dir < 0.0 else right_exit_x
		var base_y: float = float(_body_base_positions_y.get(body, body.position.y))
		var base_sy: float = float(_body_base_scales_y.get(body, body.scale.y))
		var dur: float = maxf(0.2, npc_flee_duration + (float(flee_idx) * 0.06))
		var spin_total: float = flee_dir * npc_flee_spin_deg

		var move_tw := create_tween()
		move_tw.set_parallel(true)
		move_tw.tween_property(body, "position:x", target_x, dur).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
		move_tw.tween_property(body, "rotation_degrees", spin_total, dur).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

		var hop_tw := create_tween()
		hop_tw.tween_property(body, "position:y", base_y - npc_flee_jump_height, dur * 0.35).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		hop_tw.tween_property(body, "position:y", base_y + (npc_flee_jump_height * 0.35), dur * 0.65).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

		var stretch_tw := create_tween()
		stretch_tw.tween_property(body, "scale:y", base_sy * 1.24, dur * 0.35).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		stretch_tw.tween_property(body, "scale:y", base_sy * 0.85, dur * 0.65).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)

		_flee_tweens.append(move_tw)
		_flee_tweens.append(hop_tw)
		_flee_tweens.append(stretch_tw)
		flee_idx += 1

func _reset_bodies_to_rest_pose() -> void:
	for i in range(queue_bodies.size()):
		var body: Node2D = queue_bodies[i]
		if body == null or not is_instance_valid(body):
			continue
		body.rotation_degrees = 0.0
		if _body_base_positions_y.has(body):
			body.position.y = float(_body_base_positions_y[body])
		if _body_base_scales_x.has(body):
			body.scale.x = float(_body_base_scales_x[body])
		if _body_base_scales_y.has(body):
			body.scale.y = float(_body_base_scales_y[body])

	_reset_heads_and_bob_to_rest()

	if _bathroom != null and is_instance_valid(_bathroom):
		_bathroom.scale.y = _bathroom_base_scale_y
		_bathroom.position.y = _bathroom_base_pos_y

	var bg_people := _get_background_people_node()
	if bg_people != null and is_instance_valid(bg_people):
		bg_people.scale.y = _bg_people_base_scale_y

	var cam := _get_camera_node()
	if cam != null and is_instance_valid(cam):
		cam.zoom = _camera_base_zoom
		cam.position = _camera_base_position

func _reset_heads_and_bob_to_rest() -> void:
	for body in _body_bob_times.keys():
		_body_bob_times[body] = 0.0
	_bg_people_bob_time = 0.0
	_camera_pulse_time = 0.0
	_last_beat_index = -1
	_last_music_time = -1.0

	for i in range(_head_nodes.size()):
		var head: Node2D = _head_nodes[i]
		if head != null and is_instance_valid(head):
			head.rotation_degrees = _head_base_rotations[i]

func _reset_player_head_to_normal() -> void:
	if _player_heads.is_empty():
		return
	_error_head_token += 1
	var straight: Node2D = _player_heads.get("straight")
	var turned: Node2D = _player_heads.get("turned")
	var orig_s: bool = bool(_player_heads.get("orig_straight_vis", true))
	var orig_t: bool = bool(_player_heads.get("orig_turned_vis", false))

	if straight != null and is_instance_valid(straight):
		straight.visible = orig_s
	if turned != null and is_instance_valid(turned):
		turned.visible = orig_t

func _set_player_error_face_persistent() -> void:
	if _player_heads.is_empty():
		return
	_error_head_token += 1
	var straight: Node2D = _player_heads.get("straight")
	var turned: Node2D = _player_heads.get("turned")
	var orig_s: bool = bool(_player_heads.get("orig_straight_vis", true))
	var orig_t: bool = bool(_player_heads.get("orig_turned_vis", false))

	if straight != null and is_instance_valid(straight) and turned != null and is_instance_valid(turned):
		straight.visible = not orig_s
		turned.visible = not orig_t
	elif straight != null and is_instance_valid(straight):
		straight.visible = not orig_s
	elif turned != null and is_instance_valid(turned):
		turned.visible = not orig_t

func _play_ok_sound() -> void:
	var player := ok_audio_player if (ok_audio_player != null and is_instance_valid(ok_audio_player)) else _default_ok_audio
	if player != null and is_instance_valid(player):
		player.stop()
		player.play()

func _play_error_sound() -> void:
	var player := error_audio_player if (error_audio_player != null and is_instance_valid(error_audio_player)) else _default_error_audio
	if player != null and is_instance_valid(player):
		player.stop()
		player.play()

func _get_level_label() -> Label:
	if level_label != null and is_instance_valid(level_label):
		return level_label
	if _default_level_label != null and is_instance_valid(_default_level_label):
		return _default_level_label
	return null

func _update_level_label() -> void:
	var lbl := _get_level_label()
	if lbl != null and is_instance_valid(lbl):
		lbl.text = level_text_format % _current_level

func _get_restart_button() -> TouchScreenButton:
	if restart_button != null and is_instance_valid(restart_button):
		return restart_button
	if _default_restart_button != null and is_instance_valid(_default_restart_button):
		return _default_restart_button
	return null

func _setup_restart_button() -> void:
	var btn := _get_restart_button()
	if btn != null and is_instance_valid(btn):
		btn.z_index = 2
		btn.visible = false
		if not btn.pressed.is_connected(_on_restart_pressed):
			btn.pressed.connect(_on_restart_pressed)

func _set_restart_button_visible(is_vis: bool) -> void:
	var btn := _get_restart_button()
	if btn != null and is_instance_valid(btn):
		if is_vis:
			var bathroom_z: int = _bathroom.z_index if (_bathroom != null and is_instance_valid(_bathroom)) else 10
			btn.z_index = maxi(btn.z_index, bathroom_z + 20)
		else:
			btn.z_index = 2
		btn.visible = is_vis

func _on_restart_pressed() -> void:
	restart_game()

func restart_game() -> void:
	var was_timeout: bool = _is_time_out

	_timeout_sequence_token += 1
	_cancel_flee_tweens()
	_reset_swipe_state()
	_hide_player_feedback_arrow()
	_set_restart_button_visible(false)
	_set_poop_bubble_visible(false)
	_bathroom_dance_active = false
	_bathroom_bob_time = 0.0
	_bg_people_bob_time = 0.0
	_camera_pulse_time = 0.0
	_has_entered_bathroom = false
	_is_time_out = false
	_is_caught = false
	_is_moving = false
	_player_index = 0
	_last_beat_index = -1
	_last_music_time = -1.0
	_reset_player_head_to_normal()

	if was_timeout:
		_reset_difficulty_to_level_one()
	else:
		_current_level += 1
		_update_level_label()
		dance_bob_enabled = _base_dance_bob_enabled
		if difficulty_scaling_enabled:
			var step_index: int = maxi(0, _current_level - 2)
			var speed_mult: float = maxf(0.1, difficulty_music_pitch_multiplier)
			if step_index < level_pitch_multipliers.size():
				speed_mult = maxf(0.1, level_pitch_multipliers[step_index])

			var max_cap: float = maxf(_base_music_pitch_scale, max_music_pitch_scale)
			if music_player != null and is_instance_valid(music_player) and "pitch_scale" in music_player:
				var current_pitch: float = float(music_player.get("pitch_scale"))
				var next_pitch: float = minf(max_cap, current_pitch * speed_mult)
				music_player.set("pitch_scale", next_pitch)

			if sync_to_music_bpm:
				bpm *= speed_mult
			else:
				bpm += difficulty_bpm_step
			dance_bob_speed += difficulty_bob_speed_step

			var arrow_factor: float = pow(speed_mult, arrow_speed_scale_with_level) if arrow_speed_scale_with_level > 0.0 else 1.0
			var scaled_min_int: float = min_turn_interval / arrow_factor
			var scaled_max_int: float = max_turn_interval / arrow_factor
			min_turn_interval = maxf(min_allowed_turn_interval, minf(scaled_min_int, min_turn_interval * difficulty_turn_interval_scale))
			max_turn_interval = maxf(min_turn_interval + 0.15, minf(scaled_max_int, max_turn_interval * difficulty_turn_interval_scale))

			var scaled_min_dur: float = head_turn_min_duration / arrow_factor
			var scaled_max_dur: float = head_turn_max_duration / arrow_factor
			head_turn_min_duration = maxf(min_allowed_turn_duration, minf(scaled_min_dur, head_turn_min_duration * difficulty_turn_duration_scale))
			head_turn_max_duration = maxf(head_turn_min_duration + 0.1, minf(scaled_max_dur, head_turn_max_duration * difficulty_turn_duration_scale))

			look_back_chance = minf(max_allowed_look_back_chance, look_back_chance + difficulty_look_back_chance_step)

	if not _initial_queue_bodies.is_empty():
		queue_bodies = _initial_queue_bodies.duplicate()

	for i in range(queue_bodies.size()):
		var body: Node2D = queue_bodies[i]
		if body == null or not is_instance_valid(body):
			continue
		body.visible = true
		body.rotation_degrees = 0.0
		body.position.x = _get_slot_target_x(i, body)
		if _body_base_positions_y.has(body):
			body.position.y = float(_body_base_positions_y[body])
		if _body_base_scales_x.has(body):
			body.scale.x = float(_body_base_scales_x[body])
		if _body_base_scales_y.has(body):
			body.scale.y = float(_body_base_scales_y[body])

	if _bathroom != null and is_instance_valid(_bathroom):
		_bathroom.scale.y = _bathroom_base_scale_y
		_bathroom.position.y = _bathroom_base_pos_y

	var bg_people := _get_background_people_node()
	if bg_people != null and is_instance_valid(bg_people):
		bg_people.scale.y = _bg_people_base_scale_y

	var cam := _get_camera_node()
	if cam != null and is_instance_valid(cam):
		cam.zoom = _camera_base_zoom
		cam.position = _camera_base_position

	_reseed_all_for_level()
	_setup_heads()
	_reset_heads_and_bob_to_rest()
	_init_dance_states()
	_roll_character_intensities()
	_hide_all_npc_arrows(true)

	if music_player != null and is_instance_valid(music_player) and music_player.has_method("play"):
		music_player.call("play")
	_sync_music_playing_state()

func _load_texture_from_override_or_path(override_tex: Texture2D, default_path: String) -> Texture2D:
	if override_tex != null:
		return override_tex
	if default_path != "" and ResourceLoader.exists(default_path):
		var res := ResourceLoader.load(default_path, "Texture2D", ResourceLoader.CACHE_MODE_REUSE)
		if res is Texture2D:
			return res as Texture2D
	return null

func _load_arrow_textures() -> void:
	_arrow_textures.clear()
	_arrow_textures["up"] = _load_texture_from_override_or_path(arrow_1_up_texture, arrow_1_up_path)
	_arrow_textures["right"] = _load_texture_from_override_or_path(arrow_2_right_texture, arrow_2_right_path)
	_arrow_textures["down"] = _load_texture_from_override_or_path(arrow_3_down_texture, arrow_3_down_path)
	_arrow_textures["left"] = _load_texture_from_override_or_path(arrow_4_left_texture, arrow_4_left_path)

func _apply_arrow_texture(arrow_node: Node2D, dir_key: String) -> void:
	if arrow_node == null or not is_instance_valid(arrow_node):
		return
	var tex: Texture2D = _arrow_textures.get(dir_key, null)
	if tex == null:
		return

	if arrow_node is Sprite2D:
		(arrow_node as Sprite2D).texture = tex
	else:
		for child in arrow_node.get_children():
			if child is Sprite2D:
				(child as Sprite2D).texture = tex
				break

func _get_camera_node() -> Camera2D:
	if camera_node != null and is_instance_valid(camera_node):
		return camera_node
	if _default_camera != null and is_instance_valid(_default_camera):
		camera_node = _default_camera
		return camera_node
	return null

func _collect_camera_transforms() -> void:
	var cam := _get_camera_node()
	if cam != null and is_instance_valid(cam):
		_camera_base_zoom = cam.zoom
		_camera_base_position = cam.position
		_camera_base_global_position = cam.global_position

func _get_background_people_node() -> Node2D:
	if background_people_node != null and is_instance_valid(background_people_node):
		return background_people_node
	if _default_bg_people != null and is_instance_valid(_default_bg_people):
		background_people_node = _default_bg_people
		return background_people_node
	return null

func _collect_background_people_transforms() -> void:
	var bg_people := _get_background_people_node()
	if bg_people != null and is_instance_valid(bg_people):
		_bg_people_base_scale_y = bg_people.scale.y

func _collect_bathroom_transforms() -> void:
	if _bathroom != null and is_instance_valid(_bathroom):
		_bathroom_base_scale_y = _bathroom.scale.y
		_bathroom_base_pos_y = _bathroom.position.y

func _collect_slot_anchors() -> void:
	_slot_anchor_x.clear()
	_body_base_positions_x.clear()
	for body in queue_bodies:
		if body != null and is_instance_valid(body):
			_slot_anchor_x.append(body.position.x)
			_body_base_positions_x[body] = body.position.x
		else:
			_slot_anchor_x.append(0.0)

func _get_slot_target_x(slot_index: int, body: Node2D) -> float:
	if use_anchor_slots and slot_index >= 0 and slot_index < _slot_anchor_x.size():
		return _slot_anchor_x[slot_index]
	if body != null and is_instance_valid(body) and _body_base_positions_x.has(body):
		return float(_body_base_positions_x[body])
	return body.position.x if (body != null and is_instance_valid(body)) else 0.0

func _init_dance_states() -> void:
	_body_bob_times.clear()
	_body_speed_mults.clear()
	_body_slow_timers.clear()
	_body_is_slowed.clear()

	for body in queue_bodies:
		if body == null or not is_instance_valid(body):
			continue
		var rng := _allocate_new_seed_for_body(body)
		var low_int: float = minf(dance_slowdown_min_interval, dance_slowdown_max_interval)
		var high_int: float = maxf(dance_slowdown_min_interval, dance_slowdown_max_interval)
		_body_bob_times[body] = 0.0
		_body_speed_mults[body] = 1.0
		_body_is_slowed[body] = false
		_body_slow_timers[body] = rng.randf_range(low_int, high_int)

func _process(delta: float) -> void:
	var safe_delta: float = _clamp_delta(delta)
	_check_music_finished()
	if _is_time_out:
		return

	_update_npc_random_turns(safe_delta)

	if not dance_bob_enabled:
		for i in range(_head_nodes.size()):
			var head: Node2D = _head_nodes[i]
			if head != null and is_instance_valid(head):
				head.rotation_degrees = _head_base_rotations[i]
		var bg_people_rest := _get_background_people_node()
		if bg_people_rest != null and is_instance_valid(bg_people_rest):
			bg_people_rest.scale.y = _bg_people_base_scale_y
		var cam_rest := _get_camera_node()
		if cam_rest != null and is_instance_valid(cam_rest):
			cam_rest.zoom = _camera_base_zoom
			cam_rest.position = _camera_base_position
		return

	var base_step: float = 0.0
	if sync_to_music_bpm and bpm > 0.0:
		var beat_duration: float = 60.0 / bpm
		var song_time: float = _get_music_time()
		var exact_beat: float = song_time / beat_duration
		var beat_index: int = int(floor(exact_beat))
		if reroll_intensity_each_beat and beat_index != _last_beat_index:
			_last_beat_index = beat_index
			_roll_character_intensities()

		var dt_song: float = safe_delta
		if _last_music_time >= 0.0 and song_time >= _last_music_time:
			dt_song = minf(song_time - _last_music_time, max_delta_step)
		_last_music_time = song_time
		base_step = (dt_song / beat_duration) * TAU
	else:
		_last_music_time = -1.0
		base_step = safe_delta * dance_bob_speed

	for i in range(queue_bodies.size()):
		var body: Node2D = queue_bodies[i]
		if body == null or not is_instance_valid(body):
			continue

		_update_body_slowdown(body, safe_delta)
		var mult: float = _body_speed_mults.get(body, 1.0)
		var curr_bob: float = _body_bob_times.get(body, 0.0) + (base_step * mult)
		_body_bob_times[body] = curr_bob

		var intensity: float = _get_body_intensity(body)
		var phase: float = float(i) * dance_phase_step
		var squash: float = sin(curr_bob + phase) * body_squash_amount * intensity
		var base_sy: float = _body_base_scales_y.get(body, body.scale.y)
		body.scale.y = base_sy + squash

	for i in range(_head_nodes.size()):
		var head: Node2D = _head_nodes[i]
		if head == null or not is_instance_valid(head):
			continue
		var owner_body: Node2D = _head_owner_bodies[i] if i < _head_owner_bodies.size() else null
		var body_idx: int = queue_bodies.find(owner_body)
		var safe_idx: int = body_idx if body_idx >= 0 else 0
		var intensity: float = _get_body_intensity(owner_body)
		var bob_t: float = _body_bob_times.get(owner_body, 0.0) if owner_body != null else 0.0
		var phase: float = (float(safe_idx) * dance_phase_step) + 0.35
		var angle: float = sin(bob_t + phase) * head_bob_angle_deg * intensity
		head.rotation_degrees = _head_base_rotations[i] + angle

	_update_background_people_dance(base_step)
	_update_camera_zoom_pulse(base_step)
	_update_bathroom_dance(base_step)

func _update_camera_zoom_pulse(base_step: float) -> void:
	var cam := _get_camera_node()
	if cam == null or not is_instance_valid(cam):
		return

	if not camera_zoom_pulse_enabled or camera_zoom_pulse_amount <= 0.0 or _is_caught or _is_time_out:
		cam.zoom = _camera_base_zoom
		cam.position = _camera_base_position
		return

	_camera_pulse_time += base_step
	var pulse_norm: float = clampf(absf(sin(_camera_pulse_time)) * camera_zoom_pulse_intensity, 0.0, 2.0)
	var zoom_delta: float = pulse_norm * camera_zoom_pulse_amount
	cam.zoom = _camera_base_zoom + Vector2(zoom_delta, zoom_delta)

	if _player_body != null and is_instance_valid(_player_body) and camera_follow_player_strength > 0.0 and zoom_delta > 0.0:
		var to_player_world: Vector2 = _player_body.global_position - _camera_base_global_position
		var pull_ratio: float = clampf((zoom_delta / maxf(0.0001, _camera_base_zoom.x)) * camera_follow_player_strength, 0.0, 0.45)
		var world_target: Vector2 = _camera_base_global_position + (to_player_world * pull_ratio)
		if cam.get_parent() is Node2D:
			var parent_2d := cam.get_parent() as Node2D
			cam.position = parent_2d.to_local(world_target)
		else:
			cam.global_position = world_target
	else:
		cam.position = _camera_base_position

func _update_background_people_dance(base_step: float) -> void:
	var bg_people := _get_background_people_node()
	if bg_people == null or not is_instance_valid(bg_people):
		return

	if not background_dance_enabled:
		bg_people.scale.y = _bg_people_base_scale_y
		return

	_bg_people_bob_time += base_step
	var wave: float = sin(_bg_people_bob_time + background_phase_offset) * background_dance_intensity
	bg_people.scale.y = _bg_people_base_scale_y + (wave * background_squash_amount)

func _update_bathroom_dance(base_step: float) -> void:
	if _bathroom == null or not is_instance_valid(_bathroom):
		return

	_bathroom.position.y = _bathroom_base_pos_y

	if not _bathroom_dance_active or not bathroom_dance_enabled:
		_bathroom.scale.y = _bathroom_base_scale_y
		return

	_bathroom_bob_time += base_step
	var wave: float = sin(_bathroom_bob_time) * bathroom_dance_intensity
	_bathroom.scale.y = _bathroom_base_scale_y + (wave * bathroom_squash_amount)

func _update_body_slowdown(body: Node2D, delta: float) -> void:
	var mult: float = _body_speed_mults.get(body, 1.0)
	var is_slowed: bool = _body_is_slowed.get(body, false)
	var timer: float = _body_slow_timers.get(body, 1.0)
	var blend_alpha: float = clampf(delta * dance_slow_blend_speed, 0.0, 1.0)

	var low_int: float = minf(dance_slowdown_min_interval, dance_slowdown_max_interval)
	var high_int: float = maxf(dance_slowdown_min_interval, dance_slowdown_max_interval)
	var low_dur: float = minf(dance_slowdown_duration_min, dance_slowdown_duration_max)
	var high_dur: float = maxf(dance_slowdown_duration_min, dance_slowdown_duration_max)

	if not dance_slowdown_enabled or _is_caught or _is_time_out:
		_body_is_slowed[body] = false
		_body_speed_mults[body] = lerpf(mult, 1.0, blend_alpha)
		return

	timer -= delta
	if timer <= 0.0:
		var rng := _allocate_new_seed_for_body(body)
		if is_slowed:
			is_slowed = false
			timer = rng.randf_range(low_int, high_int)
		else:
			if rng.randf() < dance_slowdown_chance:
				is_slowed = true
				timer = rng.randf_range(low_dur, high_dur)
			else:
				timer = rng.randf_range(low_int, high_int)

	var target_mult: float = dance_slow_speed_factor if is_slowed else 1.0
	_body_is_slowed[body] = is_slowed
	_body_slow_timers[body] = timer
	_body_speed_mults[body] = lerpf(mult, target_mult, blend_alpha)

func _get_music_time() -> float:
	if music_player != null and is_instance_valid(music_player):
		var playing_val: Variant = music_player.get("playing")
		var is_playing: bool = bool(playing_val) if playing_val is bool else false
		if is_playing and music_player.has_method("get_playback_position"):
			var t: float = float(music_player.call("get_playback_position")) + AudioServer.get_time_since_last_mix()
			return maxf(0.0, t - AudioServer.get_output_latency())
	return float(Time.get_ticks_msec()) * 0.001

func _roll_character_intensities() -> void:
	_character_intensities.clear()
	var low: float = minf(min_character_intensity, max_character_intensity)
	var high: float = maxf(min_character_intensity, max_character_intensity)
	for body in queue_bodies:
		if body == null or not is_instance_valid(body):
			continue
		if random_intensity_enabled:
			var rng := _allocate_new_seed_for_body(body)
			_character_intensities[body] = rng.randf_range(low, high)
		else:
			_character_intensities[body] = 1.0

func _get_body_intensity(body: Node2D) -> float:
	if not random_intensity_enabled or body == null:
		return 1.0
	return _character_intensities.get(body, 1.0)

func _can_player_proceed() -> bool:
	return not _is_moving and not _is_caught and not _has_entered_bathroom and not _is_time_out

func _reset_swipe_state() -> void:
	_swipe_active = false
	_swipe_touch_index = -1
	_swipe_start_pos = Vector2.ZERO
	_swipe_triggered = false

func _resolve_swipe_direction(delta_pos: Vector2) -> String:
	var min_dist: float = maxf(5.0, swipe_min_distance)
	if delta_pos.length() < min_dist:
		return ""
	if absf(delta_pos.x) >= absf(delta_pos.y):
		return "right" if delta_pos.x > 0.0 else "left"
	else:
		return "down" if delta_pos.y > 0.0 else "up"

func _handle_swipe_input(event: InputEvent) -> bool:
	if not swipe_enabled:
		return false

	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			if not _swipe_active and _can_player_proceed():
				_swipe_active = true
				_swipe_touch_index = touch.index
				_swipe_start_pos = touch.position
				_swipe_triggered = false
		else:
			if _swipe_active and touch.index == _swipe_touch_index:
				var was_triggered: bool = _swipe_triggered
				var dir: String = _resolve_swipe_direction(touch.position - _swipe_start_pos)
				_reset_swipe_state()
				if not was_triggered and dir != "" and _can_player_proceed():
					try_advance_with_direction(dir)
					return true
		return false

	if event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if _swipe_active and drag.index == _swipe_touch_index and not _swipe_triggered:
			if swipe_trigger_on_drag and _can_player_proceed():
				var dir: String = _resolve_swipe_direction(drag.position - _swipe_start_pos)
				if dir != "":
					_swipe_triggered = true
					try_advance_with_direction(dir)
					return true
		return false

	return false

func _unhandled_input(event: InputEvent) -> void:
	if _handle_swipe_input(event):
		return

	if not _can_player_proceed():
		_hide_all_npc_arrows()
		return

	var pressed_dir: String = _get_pressed_direction(event)
	if pressed_dir != "":
		try_advance_with_direction(pressed_dir)

func _get_pressed_direction(event: InputEvent) -> String:
	if event.is_action_pressed("ui_up"):
		return "up"
	if event.is_action_pressed("ui_down"):
		return "down"
	if event.is_action_pressed("ui_left"):
		return "left"
	if event.is_action_pressed("ui_right"):
		return "right"
	return ""

func _hide_npc_arrow(body: Node2D, clear_coyote: bool = false) -> void:
	if body == null or not _npc_heads.has(body):
		return
	var data: Dictionary = _npc_heads[body]
	var arrow_node: Node2D = data.get("arrow_node", null)
	if arrow_node != null and is_instance_valid(arrow_node):
		arrow_node.visible = false
	data["active_arrow_dir"] = ""
	if clear_coyote:
		data["coyote_timer"] = 0.0
		data["coyote_arrow_dir"] = ""

func _hide_all_npc_arrows(clear_coyote: bool = true) -> void:
	for body in _npc_heads.keys():
		if body != null and is_instance_valid(body):
			_hide_npc_arrow(body, clear_coyote)

func _roll_and_show_npc_arrow(body: Node2D) -> void:
	if body == null or not is_instance_valid(body) or not _npc_heads.has(body):
		return
	var data: Dictionary = _npc_heads[body]
	var arrow_node: Node2D = data.get("arrow_node", null)
	if arrow_node == null or not is_instance_valid(arrow_node):
		data["active_arrow_dir"] = ""
		data["coyote_timer"] = 0.0
		data["coyote_arrow_dir"] = ""
		return

	if not _can_player_proceed():
		arrow_node.visible = false
		data["active_arrow_dir"] = ""
		data["coyote_timer"] = 0.0
		data["coyote_arrow_dir"] = ""
		return

	var rng := _allocate_new_seed_for_body(body)
	var roll: int = rng.randi_range(1, 4)
	var chosen_dir: String = str(ROLL_TO_DIR.get(roll, "right"))
	_apply_arrow_texture(arrow_node, chosen_dir)
	arrow_node.visible = true
	data["active_arrow_dir"] = chosen_dir
	data["coyote_timer"] = 0.0
	data["coyote_arrow_dir"] = chosen_dir

func _update_npc_random_turns(delta: float) -> void:
	if _is_caught or _has_entered_bathroom or _is_time_out:
		_hide_all_npc_arrows(true)
		return

	var low_turn: float = minf(min_turn_interval, max_turn_interval)
	var high_turn: float = maxf(min_turn_interval, max_turn_interval)
	var low_back: float = minf(head_turn_min_duration, head_turn_max_duration)
	var high_back: float = maxf(head_turn_min_duration, head_turn_max_duration)

	for body in _npc_heads.keys():
		if body == null or not is_instance_valid(body):
			continue
		var data: Dictionary = _npc_heads[body]

		var coyote_t: float = float(data.get("coyote_timer", 0.0))
		if coyote_t > 0.0:
			coyote_t = maxf(0.0, coyote_t - delta)
			data["coyote_timer"] = coyote_t
			if coyote_t <= 0.0:
				data["coyote_arrow_dir"] = ""

		var t: float = float(data["timer"]) - delta
		data["timer"] = t
		if t <= 0.0:
			var rng := _allocate_new_seed_for_body(body)
			var currently_back: bool = bool(data["looking_back"])
			if currently_back:
				_set_npc_looking_back(body, false)
				data["timer"] = rng.randf_range(low_turn, high_turn)
			else:
				var want_back: bool = rng.randf() < look_back_chance
				_set_npc_looking_back(body, want_back)
				if want_back:
					data["timer"] = rng.randf_range(low_back, high_back)
				else:
					data["timer"] = rng.randf_range(low_turn, high_turn)

func _set_npc_looking_back(body: Node2D, looking_back: bool) -> void:
	if body == null or not is_instance_valid(body) or not _npc_heads.has(body):
		return
	var data: Dictionary = _npc_heads[body]
	var was_back: bool = bool(data.get("looking_back", false))
	var prev_arrow_dir: String = str(data.get("active_arrow_dir", ""))
	var effective_back: bool = looking_back and _can_player_proceed()
	data["looking_back"] = effective_back

	var straight: Node2D = data["straight"]
	var turned: Node2D = data["turned"]
	if straight != null and is_instance_valid(straight):
		straight.visible = not effective_back
	if turned != null and is_instance_valid(turned):
		turned.visible = effective_back

	if effective_back:
		_roll_and_show_npc_arrow(body)
	else:
		_hide_npc_arrow(body, false)
		if was_back and coyote_time_after_turn_back > 0.0 and prev_arrow_dir != "" and _can_player_proceed():
			data["coyote_timer"] = coyote_time_after_turn_back
			data["coyote_arrow_dir"] = prev_arrow_dir
		else:
			data["coyote_timer"] = 0.0
			data["coyote_arrow_dir"] = ""

	var active_head: Node2D = turned if effective_back else straight
	if active_head != null and is_instance_valid(active_head):
		var existing_tween: Tween = data.get("head_tween")
		if existing_tween != null and existing_tween.is_running():
			existing_tween.kill()
		var base_rot: float = _get_head_base_rotation(active_head)
		var flip_dir: float = -1.0 if effective_back else 1.0
		active_head.rotation_degrees = base_rot + (flip_dir * head_bob_angle_deg * 1.4)
		var head_tween := create_tween().set_trans(Tween.TRANS_BACK).set_ease(npc_head_flip_ease)
		head_tween.tween_property(active_head, "rotation_degrees", base_rot, maxf(0.02, head_flip_anim_duration))
		data["head_tween"] = head_tween

func _get_head_base_rotation(head: Node2D) -> float:
	var idx: int = _head_nodes.find(head)
	if idx >= 0 and idx < _head_base_rotations.size():
		return _head_base_rotations[idx]
	return 0.0

func _trigger_player_error_head() -> void:
	if _player_heads.is_empty():
		return

	_error_head_token += 1
	var current_token: int = _error_head_token

	var straight: Node2D = _player_heads.get("straight")
	var turned: Node2D = _player_heads.get("turned")
	var orig_s: bool = bool(_player_heads.get("orig_straight_vis", true))
	var orig_t: bool = bool(_player_heads.get("orig_turned_vis", false))

	if straight != null and is_instance_valid(straight) and turned != null and is_instance_valid(turned):
		straight.visible = not orig_s
		turned.visible = not orig_t
	elif straight != null and is_instance_valid(straight):
		straight.visible = not orig_s
	elif turned != null and is_instance_valid(turned):
		turned.visible = not orig_t

	await get_tree().create_timer(maxf(0.05, player_error_head_duration)).timeout

	if current_token != _error_head_token or _is_time_out:
		return
	if straight != null and is_instance_valid(straight):
		straight.visible = orig_s
	if turned != null and is_instance_valid(turned):
		turned.visible = orig_t

func try_advance_player() -> void:
	await try_advance_with_direction("right")

func try_advance_with_direction(pressed_dir: String) -> void:
	if not _can_player_proceed():
		_hide_all_npc_arrows(true)
		return

	if queue_bodies.is_empty():
		return

	_show_player_arrow_feedback(pressed_dir)
	_player_index = clampi(_player_index, 0, queue_bodies.size() - 1)

	if _player_index >= queue_bodies.size() - 1:
		if pressed_dir == "right":
			_play_ok_sound()
			await _enter_bathroom()
		else:
			_play_error_sound()
		return

	var next_index: int = _player_index + 1
	var person_ahead: Node2D = queue_bodies[next_index]

	var is_distracted: bool = false
	var expected_arrow_dir: String = "right"
	var in_coyote_window: bool = false
	var coyote_dir: String = ""

	if person_ahead != null and is_instance_valid(person_ahead) and _npc_heads.has(person_ahead):
		var npc_data: Dictionary = _npc_heads[person_ahead]
		is_distracted = bool(npc_data["looking_back"])
		expected_arrow_dir = str(npc_data.get("active_arrow_dir", "right"))
		in_coyote_window = float(npc_data.get("coyote_timer", 0.0)) > 0.0
		coyote_dir = str(npc_data.get("coyote_arrow_dir", ""))

	if is_distracted and pressed_dir == expected_arrow_dir:
		_hide_npc_arrow(person_ahead, true)
		_play_ok_sound()
		await _shift_forward_one()
	elif not is_distracted and in_coyote_window and pressed_dir == coyote_dir:
		_hide_npc_arrow(person_ahead, true)
		_play_ok_sound()
		await _shift_forward_one()
	else:
		if not is_distracted or wrong_arrow_triggers_catch:
			_hide_all_npc_arrows(true)
			_play_error_sound()
			await _get_caught_and_reset(person_ahead)

func _enter_bathroom() -> void:
	if _has_entered_bathroom or _is_time_out or _player_body == null or not is_instance_valid(_player_body):
		return

	_is_moving = true
	_has_entered_bathroom = true
	_bathroom_dance_active = false
	_hide_all_npc_arrows(true)

	if _bathroom != null and is_instance_valid(_bathroom):
		_bathroom.z_index = maxi(_bathroom.z_index, _player_body.z_index + 10)
		_bathroom.scale.y = _bathroom_base_scale_y
		_bathroom.position.y = _bathroom_base_pos_y

	var target_x: float = (_bathroom.position.x if (_bathroom != null and is_instance_valid(_bathroom)) else _player_body.position.x + 140.0) + bathroom_offset_x

	var tween := create_tween().set_trans(Tween.TRANS_QUAD).set_ease(bathroom_ease_type)
	tween.tween_property(_player_body, "position:x", target_x, enter_bathroom_duration)

	await tween.finished

	if _is_time_out:
		return

	if is_instance_valid(_player_body):
		_player_body.visible = false
	_is_moving = false
	_bathroom_bob_time = 0.0
	_bathroom_dance_active = true
	_completed_wins += 1
	if show_restart_on_win:
		_set_restart_button_visible(true)
	print("Entrato nel bagno! Vittoria #" + str(_completed_wins))

func _shift_forward_one() -> void:
	if _is_time_out:
		return
	var next_index: int = _player_index + 1
	if _player_index < 0 or next_index >= queue_bodies.size():
		return

	var player: Node2D = queue_bodies[_player_index]
	var person_ahead: Node2D = queue_bodies[next_index]
	if player == null or not is_instance_valid(player) or person_ahead == null or not is_instance_valid(person_ahead):
		return

	_is_moving = true

	queue_bodies[_player_index] = person_ahead
	queue_bodies[next_index] = player

	var target_ahead_x: float = _get_slot_target_x(_player_index, person_ahead)
	var target_player_x: float = _get_slot_target_x(next_index, player)

	var tween := create_tween().set_parallel(true).set_trans(swap_transition_type).set_ease(swap_ease_type)
	tween.tween_property(player, "position:x", target_player_x, move_duration)
	tween.tween_property(person_ahead, "position:x", target_ahead_x, move_duration)

	await tween.finished
	if _is_time_out:
		return
	if is_instance_valid(player):
		player.position.x = target_player_x
	if is_instance_valid(person_ahead):
		person_ahead.position.x = target_ahead_x
	_player_index = next_index
	_is_moving = false

func _get_caught_and_reset(spotter: Node2D) -> void:
	if _is_time_out:
		return
	_is_caught = true
	_is_moving = true
	_hide_all_npc_arrows(true)

	var has_spotter: bool = spotter != null and is_instance_valid(spotter)
	var base_scale_x: float = 1.0
	var base_x: float = 0.0
	var base_rot: float = 0.0
	var shake_tween: Tween = null

	if has_spotter:
		base_scale_x = spotter.scale.x
		base_x = spotter.position.x
		base_rot = spotter.rotation_degrees
		spotter.scale.x = -base_scale_x
		_angry_state[spotter] = {
			"base_x": base_x,
			"base_rot": base_rot
		}
		shake_tween = create_tween()
		shake_tween.tween_method(_update_angry_shake.bind(spotter), 0.0, 1.0, angry_shake_duration)

	_trigger_player_error_head()
	await _retreat_player_to_start()

	if shake_tween != null and shake_tween.is_running():
		await shake_tween.finished

	if _is_time_out:
		return

	if has_spotter and is_instance_valid(spotter):
		spotter.position.x = base_x
		spotter.rotation_degrees = base_rot
		spotter.scale.x = base_scale_x
		_angry_state.erase(spotter)
		_set_npc_looking_back(spotter, false)
		if _npc_heads.has(spotter):
			var rng := _allocate_new_seed_for_body(spotter)
			var low_turn: float = minf(min_turn_interval, max_turn_interval)
			var high_turn: float = maxf(min_turn_interval, max_turn_interval)
			_npc_heads[spotter]["timer"] = rng.randf_range(low_turn, high_turn)

	for i in range(queue_bodies.size()):
		var body: Node2D = queue_bodies[i]
		if body != null and is_instance_valid(body):
			body.rotation_degrees = 0.0
			body.position.x = _get_slot_target_x(i, body)
			if _body_base_positions_y.has(body):
				body.position.y = float(_body_base_positions_y[body])

	_is_moving = false
	_is_caught = false

func _update_angry_shake(progress: float, spotter: Node2D) -> void:
	if spotter == null or not is_instance_valid(spotter) or not _angry_state.has(spotter):
		return
	var data: Dictionary = _angry_state[spotter]
	var decay: float = 1.0 - (progress * 0.4)
	var jitter: float = sin(progress * TAU * angry_shake_frequency) * decay
	spotter.position.x = float(data["base_x"]) + (jitter * angry_shake_x)
	spotter.rotation_degrees = float(data["base_rot"]) + (jitter * angry_shake_rot_deg)

func _retreat_player_to_start() -> void:
	_hide_all_npc_arrows(true)
	var step_dur: float = move_duration * maxf(0.05, retreat_speed_multiplier)
	while _player_index > 0 and not _is_time_out:
		var prev_index: int = _player_index - 1
		if _player_index >= queue_bodies.size() or prev_index < 0:
			break

		var player: Node2D = queue_bodies[_player_index]
		var person_behind: Node2D = queue_bodies[prev_index]
		if player == null or not is_instance_valid(player) or person_behind == null or not is_instance_valid(person_behind):
			_player_index = prev_index
			continue

		queue_bodies[_player_index] = person_behind
		queue_bodies[prev_index] = player

		var target_behind_x: float = _get_slot_target_x(_player_index, person_behind)
		var target_player_x: float = _get_slot_target_x(prev_index, player)
		var player_base_rot: float = 0.0

		var tween := create_tween().set_parallel(true).set_trans(swap_transition_type).set_ease(swap_ease_type)
		tween.tween_property(person_behind, "position:x", target_behind_x, step_dur)

		var player_shake := create_tween()
		player_shake.tween_method(
			_update_player_retreat_shake.bind(player, player.position.x, target_player_x, player_base_rot),
			0.0,
			1.0,
			step_dur
		)

		await tween.finished
		if player_shake != null and player_shake.is_running():
			await player_shake.finished

		if _is_time_out:
			return

		if is_instance_valid(person_behind):
			person_behind.position.x = target_behind_x
		if is_instance_valid(player):
			player.position.x = target_player_x
			player.rotation_degrees = player_base_rot
		_player_index = prev_index

func _update_player_retreat_shake(progress: float, player: Node2D, start_x: float, target_x: float, base_rot: float) -> void:
	if player == null or not is_instance_valid(player):
		return
	var eased_t: float = lerpf(start_x, target_x, ease(progress, -1.5))
	var envelope: float = sin(progress * PI)
	var tremor: float = sin(progress * TAU * player_retreat_shake_frequency) * envelope
	var push_back: float = -player_retreat_pushback * envelope
	player.position.x = eased_t + ((tremor + push_back) * player_retreat_shake_x)
	player.rotation_degrees = base_rot + (tremor * player_retreat_shake_rot_deg)

func _setup_heads() -> void:
	_head_nodes.clear()
	_head_base_rotations.clear()
	_head_owner_bodies.clear()
	_npc_heads.clear()
	_player_heads.clear()
	_player_feedback_arrow = null

	var low_turn: float = minf(min_turn_interval, max_turn_interval)
	var high_turn: float = maxf(min_turn_interval, max_turn_interval)

	for body in queue_bodies:
		if body == null or not is_instance_valid(body):
			continue

		var straight: Node2D = null
		var turned: Node2D = null
		var arrow_node: Node2D = null

		for child in body.get_children():
			var n2d := child as Node2D
			if n2d == null or not is_instance_valid(n2d):
				continue
			if "TestaDritta" in n2d.name:
				straight = n2d
				_head_nodes.append(n2d)
				_head_base_rotations.append(n2d.rotation_degrees)
				_head_owner_bodies.append(body)
			elif "TestaGirata" in n2d.name:
				turned = n2d
				_head_nodes.append(n2d)
				_head_base_rotations.append(n2d.rotation_degrees)
				_head_owner_bodies.append(body)
			elif "Freccia" in n2d.name or "Arrow" in n2d.name:
				if arrow_node == null:
					arrow_node = n2d

		if body == _player_body:
			if arrow_node != null and is_instance_valid(arrow_node):
				_player_feedback_arrow = arrow_node
				_player_feedback_base_scale = arrow_node.scale
				_player_feedback_base_pos = arrow_node.position
				_player_feedback_base_alpha = arrow_node.modulate.a if arrow_node.modulate.a > 0.05 else 1.0
				_apply_arrow_texture(arrow_node, "right")
				arrow_node.visible = false
			_player_heads = {
				"straight": straight,
				"turned": turned,
				"orig_straight_vis": straight.visible if (straight != null and is_instance_valid(straight)) else true,
				"orig_turned_vis": turned.visible if (turned != null and is_instance_valid(turned)) else false
			}
		elif straight != null or turned != null or arrow_node != null:
			var rng := _allocate_new_seed_for_body(body)
			if straight != null and is_instance_valid(straight):
				straight.visible = true
			if turned != null and is_instance_valid(turned):
				turned.visible = false
			if arrow_node != null and is_instance_valid(arrow_node):
				_apply_arrow_texture(arrow_node, "right")
				arrow_node.visible = false
			_npc_heads[body] = {
				"straight": straight,
				"turned": turned,
				"looking_back": false,
				"timer": rng.randf_range(low_turn, high_turn),
				"head_tween": null,
				"arrow_node": arrow_node,
				"active_arrow_dir": "right",
				"coyote_timer": 0.0,
				"coyote_arrow_dir": ""
			}

func _collect_body_transforms() -> void:
	_body_base_scales_x.clear()
	_body_base_scales_y.clear()
	_body_base_positions_y.clear()
	for body in queue_bodies:
		if body != null and is_instance_valid(body):
			_body_base_scales_x[body] = body.scale.x
			_body_base_scales_y[body] = body.scale.y
			_body_base_positions_y[body] = body.position.y


func _on_stop_released() -> void:
	get_tree().change_scene_to_file(menu_scene_path)
	pass # Replace with function body.
