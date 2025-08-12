extends CanvasLayer


@onready var LeaderboardLabel := $MarginContainer/VBoxContainer/RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	draw_leaderboard()


func draw_leaderboard() -> void:
	Leaderboard.load_leaderboard()
	LeaderboardLabel.text = ""
	for i in range(10):
		var string : String
		if i < Leaderboard.leaderboard.size():
			string = str(i+1) + ".\t" + str(Leaderboard.leaderboard[i][1]) + "\t" + Leaderboard.leaderboard[i][0] +"\n"
		else:
			string = str(i+1) +".\n"
		LeaderboardLabel.append_text("[center]%s[/center]" % string)


func _on_return_title_screen_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/start_screen.tscn")


func _on_reset_pressed() -> void:
	Leaderboard.reset_leaderboard()
	draw_leaderboard()
	
