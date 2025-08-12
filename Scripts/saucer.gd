extends Area2D
class_name Saucer


var smallsound := preload("res://Assets/sounds/saucerSmall.wav")
var bigsound := preload("res://Assets/sounds/saucerBig.wav")
@onready var saucersound := $SaucerSound
@onready var firingsound := $FiringSound
@onready var cooldown := $cooldown
@onready var explosion := $Explosion
@onready var collision := $CollisionShape2D
@onready var body := $body
@onready var raycast := $ShapeCast2D
@onready var changedir := $change_direction_timer

@export var movespeed: int = 200
var horizontal_direction: int = 0
var vertical_direction: int = 0
@export var size: Global.SaucerSize
var score: int
var player_location: Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_saucer_stats()
	Global.givinglocation.connect(saving_player_location)
	saucersound.play()
	cooldown.wait_time =randf_range(1,3)
	cooldown.start()
	if horizontal_direction == -1:
		raycast.scale.x = raycast.scale.x * -1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x += horizontal_direction*movespeed*delta
	global_position.y += vertical_direction*movespeed*delta
	if raycast.is_colliding() && changedir.is_stopped():
		vertical_direction = [-1,1].pick_random()
		changedir.start()
	
	shoot()
	

func set_horizontal_direction(h_dir:int):
	horizontal_direction = h_dir

func set_saucer_size(saucersize:Global.SaucerSize):
	size = saucersize
	

func set_saucer_stats():
	match size:
		Global.SaucerSize.SMALL:
			saucersound.stream = smallsound
			scale = Vector2(1,1)
			score = 1000
		Global.SaucerSize.BIG:
			saucersound.stream = bigsound
			scale = Vector2(2,2)
			score = 200

func shoot() -> void:
	if cooldown.is_stopped():
		Global.emit_signal("saucer_shot",Global.Shooter.ENEMY,shooting_direction(),global_position)
		firingsound.play()
		cooldown.start()

func shooting_direction() -> Vector2:
	var shooting_dir := Vector2(0,0)
	match size:
		Global.SaucerSize.SMALL:
			Global.emit_signal("askinglocation")
			shooting_dir = global_position.direction_to(player_location)
		Global.SaucerSize.BIG:
			shooting_dir = Vector2(randf_range(-1,1),randf_range(-1,1))
	return shooting_dir

func saving_player_location(location:Vector2):
	player_location = location

func destroy(death_cause:Global.Shooter) -> void:
	Global.emit_signal("saucer_got_killed")
	if death_cause == Global.Shooter.PLAYER:
		Global.emit_signal("addScore",score)
	collision.call_deferred("set_disabled",true)
	cooldown.start()
	body.visible = false
	explosion.emitting = true


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()
		destroy(Global.Shooter.PLAYER)


func _on_area_entered(area: Area2D) -> void:
	if area is Asteroid:
		area.destroy(Global.Shooter.ENEMY)
		destroy(Global.Shooter.ENEMY)


func _on_explosion_finished() -> void:
	queue_free()


func _on_change_direction_timer_timeout() -> void:
	vertical_direction = 0


func _on_cooldown_timeout() -> void:
	cooldown.wait_time = randf_range(1,3)
