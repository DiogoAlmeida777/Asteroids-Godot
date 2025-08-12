extends CharacterBody2D
class_name Player

signal player_shot(shooter,direction,position)

enum States {ALIVE, DYING}

@onready var player_body := $PlayerBody
@onready var colision := $CollisionPolygon2D
@onready var shooting_pos := $ShootingPosition
@onready var cooldown := $cooldown
@onready var invulnerability := $invulnerabilityTimer
@onready var death := $deathTimer
@onready var movementanimation := $MovementAnimation
@onready var invulnerabilityanimation := $InvulnerabilityAnimation
@onready var firingsound := $FiringSound
@onready var thrustsound := $ThrustSound

var current_state : States
var spaceship_direction : Vector2
var movement_direction : Vector2 
@export var  deceleration : float = 0.01
@export var acceleration : float = 0.02
@export var speed : int = 1000
@export var rotation_speed : int = 6

var explosion_directions : Array[Vector2]
var bodyparts : Array[Line2D]

func _ready() -> void:
	colision.disabled = true
	spaceship_direction = (shooting_pos.global_position - global_position).normalized()
	movement_direction = Vector2(0,0)
	invulnerability.start()
	invulnerabilityanimation.play("invulnerable")
	explosion_directions = set_explosion_directions()
	current_state = States.ALIVE
	for c in player_body.get_children():
		bodyparts.append(c)
	Global.askinglocation.connect(give_location)

func _physics_process(delta: float) -> void:
	if current_state == States.ALIVE:
		if Input.is_action_pressed("forward"):
			movementanimation.play("moving")
			thrustsound.play()
			movement_direction = movement_direction.lerp(spaceship_direction,acceleration)
		else:
			movement_direction = movement_direction.lerp(Vector2(0,0), deceleration)

		if Input.is_action_pressed("turn_right"):
			rotate(rotation_speed*delta)
			change_direction()
		
		
		if Input.is_action_pressed("turn_left"):
			rotate(-rotation_speed*delta)
			change_direction()
	
		if Input.is_action_pressed("shoot"):
			shoot()
		
		if Input.is_action_just_pressed("hyperspace"):
			global_position = Vector2(randf_range(0,get_viewport_rect().size.x),randf_range(0,get_viewport_rect().size.x))
			movementanimation.play("hyperspace")
		global_position += movement_direction*speed*delta
	elif current_state == States.DYING:
		for i in 3:
			bodyparts[i].position += explosion_directions[i]*speed/5*delta



func change_direction() ->void:
		spaceship_direction = (shooting_pos.global_position - global_position).normalized()

func shoot() -> void:
	if cooldown.is_stopped():
		emit_signal("player_shot",Global.Shooter.PLAYER,spaceship_direction,shooting_pos.global_position)
		firingsound.play()
		cooldown.start()

func die() -> void:
	current_state = States.DYING
	colision.call_deferred("set_disabled",true)
	Global.emit_signal("player_got_killed")
	death.start()

func set_explosion_directions() -> Array[Vector2]:
	var directions : Array[Vector2]
	for i in 3:
		var dir_x = randf_range(-1,1)
		var dir_y = randf_range(-1,1)
		var explosion_dir = Vector2(dir_x,dir_y)
		directions.append(explosion_dir)
	return directions


func _on_death_timer_timeout() -> void:
	queue_free()


func _on_invulnerability_timer_timeout() -> void:
	colision.call_deferred("set_disabled",false)
	invulnerabilityanimation.stop()

func give_location():
	Global.emit_signal("givinglocation",global_position)
