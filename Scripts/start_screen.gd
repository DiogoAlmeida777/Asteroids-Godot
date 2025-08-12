extends CanvasLayer


func _ready() -> void:
	pass # Replace with function body.


func _on_play_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_high_score_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/leaderboard_screen.tscn")
