extends CanvasLayer
class_name UserInteface

@onready var scorelabel := $MarginContainer/VBoxContainer/ScoreLabel
@onready var gameoverlabel :=$MarginContainer/CenterContainer/GameOverLabel
@onready var lifeslabel := $MarginContainer/VBoxContainer/LifesLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gameoverlabel.visible = false
	scorelabel.text = str(Global.INITIAL_SCORE)
	update_lifes_label(Global.INITIAL_LIFES)
	Global.score_changed.connect(update_score_label)
	Global.lifes_changed.connect(update_lifes_label)


func update_score_label(score:int):
	scorelabel.text = str(score)

func update_lifes_label(lifes:int):
	lifeslabel.text = ""
	for i in lifes:
		lifeslabel.text += char(0197) + " "

func show_gameover_screen():
	gameoverlabel.visible = true
