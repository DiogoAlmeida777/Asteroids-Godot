extends Area2D
class_name Asteroid

signal destroyed(size,pos) 

@export var config : AsteroidsConfig 
@onready var asteroid_body := $body 
@onready var collision := $CollisionShape2D 
@onready var explosion := $Explosion
var direction : Vector2 
var speed : int 
var score : int 
@export var asteroid_size : Global.AsteroidSize 



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_bodyform()
	rotate(randf_range(0,2*PI))
	var dir_x = randf_range(-1,1)
	var dir_y = randf_range(-1,1)
	direction = Vector2(dir_x,dir_y)
	speed = randi_range(100,300)
	set_asteroid_stats()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += direction*speed*delta

func set_size(size:Global.AsteroidSize):
	asteroid_size = size
	set_asteroid_stats()

func set_config(configuration: AsteroidsConfig):
	config = configuration
	set_bodyform()
	
func set_bodyform():
	if asteroid_body:
		asteroid_body.points = config.points

func set_asteroid_stats():
	#compare asteroid_size to Size enums
	match asteroid_size:
		Global.AsteroidSize.SMALL:
			scale = Vector2(1,1)
			score = 100
		
		Global.AsteroidSize.MEDIUM:
			scale = Vector2(2.5,2.5)
			score = 50
		
		Global.AsteroidSize.LARGE:
			scale = Vector2(4,4)
			score = 20

func is_not_small():
	return asteroid_size != Global.AsteroidSize.SMALL

func destroy(death_cause:Global.Shooter):
	collision.call_deferred("set_disabled",true)
	asteroid_body.visible = false
	emit_signal("destroyed",asteroid_size,global_position)
	Global.emit_signal("play_asteroid_sound",asteroid_size)
	if death_cause == Global.Shooter.PLAYER:
		Global.emit_signal("addScore",score)
	explosion.emitting = true
	


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()
		destroy(Global.Shooter.PLAYER)


func _on_explosion_finished() -> void:
	queue_free()
