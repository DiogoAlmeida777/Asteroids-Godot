extends Node
class_name LifeManager

signal respawnPlayer
signal gameOver

var lifes : int 
const MAX_LIFES : int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lifes = Global.INITIAL_LIFES
	Global.player_got_killed.connect(player_death)
	Global.extra_life.connect(increase_life_counter)

func player_death():
	decrease_life_counter()
	ask_for_respawn()

func decrease_life_counter():
	lifes -= 1
	Global.emit_signal("lifes_changed",lifes)

func increase_life_counter():
	lifes = min(lifes+1,MAX_LIFES)
	Global.emit_signal("lifes_changed",lifes)

func ask_for_respawn():
	if lifes > 0:
		emit_signal("respawnPlayer")
	else:
		emit_signal("gameOver")
