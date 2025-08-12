extends Node
class_name leaderboard_manager

const LEADERBOARD_FILE_PATH = "user://leaderfile.save"
var leaderboard: Array = []
var initials : String
var previous_game_score : int


func update_leaderboard():
	load_leaderboard()
	if leaderboard.size() < 10:
		leaderboard.append([initials,previous_game_score])
	elif leaderboard.size() >= 10 and previous_game_score > leaderboard.back()[1]:
		leaderboard.pop_back()
		leaderboard.append([initials,previous_game_score])
	else:
		return 
	leaderboard.sort_custom(func(a, b): return a[1] > b[1])
	save_leaderboard()

func save_leaderboard():
	var leaderboard_data = FileAccess.open(LEADERBOARD_FILE_PATH, FileAccess.WRITE)
	leaderboard_data.store_var(leaderboard)
	leaderboard_data.close()

func load_leaderboard():
	var leaderboard_data = FileAccess
	if leaderboard_data.file_exists(LEADERBOARD_FILE_PATH):
		leaderboard_data = FileAccess.open(LEADERBOARD_FILE_PATH, FileAccess.READ)
		leaderboard = leaderboard_data.get_var()
		leaderboard_data.close()

func reset_leaderboard()->void:
	leaderboard.clear()
	save_leaderboard()
