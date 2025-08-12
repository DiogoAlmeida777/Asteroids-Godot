extends Area2D
class_name Bullet


var direction : Vector2 = Vector2.ZERO
var shooter : Global.Shooter
@export var radius : float = 3
@export var speed : int = 1000
@onready var circle := $Circle
@onready var collision := $CollisionPolygon2D
@onready var timer := $Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	circle.polygon = make_circle(radius,60)
	collision.polygon = circle.polygon
	timer.start()


func _process(delta: float) -> void:
	global_position += direction*speed*delta


func make_circle(radius:float,points:int) -> PackedVector2Array:
	var degrees : float = 0
	var polygon_points : PackedVector2Array
	var radians : float
	for i in points:
		radians = deg_to_rad(degrees)
		polygon_points.append(Vector2(cos(radians)*radius,sin(radians)*radius))
		degrees += 360/points 
	return polygon_points

func set_direction(dir :Vector2):
	direction = dir



func _on_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player and shooter == Global.Shooter.ENEMY:
		body.die()
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if area is Asteroid or (area is Saucer and shooter == Global.Shooter.PLAYER):
		area.destroy(shooter)
		queue_free()
