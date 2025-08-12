extends CanvasLayer

@onready var yourscore := $MarginContainer/VBoxContainer/YourScore
@onready var lineedit := $MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/LineEdit
@onready var warning := $MarginContainer/VBoxContainer/VBoxContainer/Warning
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	yourscore.text = "YOUR SCORE\n" + str(Leaderboard.previous_game_score)
	lineedit.grab_focus()
	


func _on_submit_pressed() -> void:
	if lineedit.get_text():
		Leaderboard.initials = lineedit.get_text()
		Leaderboard.update_leaderboard()
		get_tree().change_scene_to_file("res://Scenes/leaderboard_screen.tscn")
	elif warning.visible == false:
		warning.visible = true
	
	
