extends Node2D

# Copyright (c) 2026 PROXgames. All Rights Reserved.
# Visit: https://prox-games.itch.io/shift-dance

@export_file("*.tscn") var main_scene_path: String = "res://Livelli/Main.tscn"
@export_file("*.tscn") var tutorial_scene_path: String = "res://Livelli/Tutorial.tscn"

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file(main_scene_path)

func _on_tutorial_pressed() -> void:
	$TutorialPopup.visible = true


func _on_tutorial_released() -> void:
	$TutorialPopup.visible = false
