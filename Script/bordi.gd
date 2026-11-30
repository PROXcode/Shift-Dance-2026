extends Sprite2D

# Copyright (c) 2026 PROXgames. All Rights Reserved.
# Visit: https://prox-games.itch.io/shift-dance

@export var brightness_effect_enabled: bool = true
@export_range(0.0, 0.4, 0.01) var brightness_variation: float = 0.06
@export var pulse_speed: float = 3.0
@export var sync_to_bpm: bool = false
@export var bpm: float = 140.0
@export var use_self_modulate: bool = false

var _base_color: Color = Color.WHITE
var _phase: float = 0.0

func _ready() -> void:
	_base_color = self_modulate if use_self_modulate else modulate

func _process(delta: float) -> void:
	if not brightness_effect_enabled:
		_apply_brightness(0.0)
		return

	if sync_to_bpm and bpm > 0.0:
		var beat_duration: float = 60.0 / bpm
		_phase += (delta / beat_duration) * TAU
	else:
		_phase += delta * pulse_speed

	var wave: float = sin(_phase)
	_apply_brightness(wave * brightness_variation)

func _apply_brightness(offset: float) -> void:
	var factor: float = maxf(0.1, 1.0 + offset)
	var c := Color(
		clampf(_base_color.r * factor, 0.0, 2.0),
		clampf(_base_color.g * factor, 0.0, 2.0),
		clampf(_base_color.b * factor, 0.0, 2.0),
		_base_color.a
	)
	if use_self_modulate:
		self_modulate = c
	else:
		modulate = c
