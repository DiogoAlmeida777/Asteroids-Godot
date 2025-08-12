extends Node2D
class_name Main


@onready var current_player : Player
@onready var lifemanager : LifeManager = $LifeManager
@onready var asteroidspawner : AsteroidSpawner = $AsteroidSpawner
@onready var UI : UserInteface = $UI
@onready var scorecounter: ScoreCounter = $ScoreCounter
@onready var gameovertimer := $GameOverTimer
@export var bullet : PackedScene
@export var player : PackedScene

var screen_size : Vector2

func _ready() -> void:
	screen_size = get_viewport_rect().size
	spawn_player()
	lifemanager.respawnPlayer.connect(spawn_player)
	lifemanager.gameOver.connect(on_game_over)
	Global.saucer_shot.connect(spawn_bullet)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_bullet(shooter:Global.Shooter,direction: Vector2, position: Vector2):
	var bullet_spawned:= bullet.instantiate()
	bullet_spawned.shooter = shooter
	bullet_spawned.set_direction(direction)
	bullet_spawned.global_position = position
	add_child(bullet_spawned)

func spawn_player():
	var new_player = player.instantiate()
	new_player.global_position = Vector2(screen_size.x/2,screen_size.y/2)
	current_player = new_player
	current_player.player_shot.connect(spawn_bullet)
	call_deferred("add_child",current_player)
	

func on_game_over():
	UI.show_gameover_screen()
	Leaderboard.previous_game_score = scorecounter.score
	gameovertimer.start()


func _on_game_over_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/score_screen.tscn")
