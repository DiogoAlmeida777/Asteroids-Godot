extends Node
class_name ScoreCounter

var score : int
var extra_life_meter : int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score = Global.INITIAL_SCORE
	extra_life_meter = 0
	Global.addScore.connect(on_add_score)
	#load_leaderboard()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if extra_life_meter >= 10000:
		Global.emit_signal("extra_life")
		extra_life_meter -= 10000
	if score >= 40000:
		Global.emit_signal("spawn_small_saucers_only")

func on_add_score(points:int):
	score +=points
	extra_life_meter += points
	Global.emit_signal("score_changed",score)
