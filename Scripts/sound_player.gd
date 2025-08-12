extends Node
class_name SoundPlayer

@onready var soundplayer := $AudioStreamPlayer
@onready var backgroundsound := $BackgroundSound

var LargeSound := preload("res://Assets/sounds/bangLarge.wav")
var MediumSound := preload("res://Assets/sounds/bangMedium.wav")
var SmallSound := preload("res://Assets/sounds/bangSmall.wav")
var ExtraLifeSound := preload("res://Assets/sounds/extraShip.wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	backgroundsound.play()
	Global.play_asteroid_sound.connect(on_play_asteroid_sound)
	Global.player_got_killed.connect(on_ship_destroyed)
	Global.saucer_got_killed.connect(on_ship_destroyed)
	Global.extra_life.connect(on_extra_life)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func on_play_asteroid_sound(size:Global.AsteroidSize):
	match size:
		Global.AsteroidSize.LARGE:
			soundplayer.stream = LargeSound
		Global.AsteroidSize.MEDIUM:
			soundplayer.stream = MediumSound
		Global.AsteroidSize.SMALL:
			soundplayer.stream = SmallSound
	soundplayer.play()

func on_ship_destroyed():
	soundplayer.stream = LargeSound
	soundplayer.play()

func on_extra_life():
	soundplayer.stream = ExtraLifeSound
	soundplayer.play()
