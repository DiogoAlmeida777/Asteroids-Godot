extends Node2D
class_name AsteroidSpawner


@export var asteroid : PackedScene
@export var asteroid_type1 : AsteroidsConfig = preload("res://Resources/asteroid_type1.tres")
@export var asteroid_type2 : AsteroidsConfig = preload("res://Resources/asteroid_type2.tres")
@export var asteroid_type3 : AsteroidsConfig = preload("res://Resources/asteroid_type3.tres")
var asteroid_types : Array[AsteroidsConfig] = [asteroid_type1,asteroid_type2,asteroid_type3]

var nr_of_large_asteroids : int
const MAX_ASTEROIDS : int = 12

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nr_of_large_asteroids = 4
	spawn_multiple_large_asteroids(nr_of_large_asteroids)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_children().is_empty():
		nr_of_large_asteroids = min(nr_of_large_asteroids+1,MAX_ASTEROIDS)
		spawn_multiple_large_asteroids(nr_of_large_asteroids)


func spawn_multiple_large_asteroids(number_of_asteroids: int):
	var position : Vector2
	for i in number_of_asteroids:
		position = valid_spawn_position()
		spawn_asteroid(Global.AsteroidSize.LARGE,position)

func valid_spawn_position()->Vector2:
	var screen_size := get_viewport_rect().size
	var position : Vector2
	if randi()%2 == 0: #Comes from above or below
		position.x = randf_range(0,screen_size.x)
		position.y = [0,screen_size.y].pick_random()
	else: #Comes from left or right
		position.x = [0,screen_size.x].pick_random()
		position.y = randf_range(0,screen_size.y)
	position = Vector2(position.x,position.y)
	return position


func spawn_asteroid(size: Global.AsteroidSize,position:Vector2):
	var new_asteroid = asteroid.instantiate()
	new_asteroid.set_config(asteroid_types.pick_random())
	new_asteroid.destroyed.connect(spawn_asteroid_chunks)
	new_asteroid.asteroid_size = size
	new_asteroid.global_position = position
	add_child(new_asteroid)

func spawn_asteroid_chunks(size: Global.AsteroidSize,position:Vector2):
	match size:
		Global.AsteroidSize.LARGE:
			for i in 2:
				call_deferred("spawn_asteroid", Global.AsteroidSize.MEDIUM, position)
		Global.AsteroidSize.MEDIUM:
			for i in 2:
				call_deferred("spawn_asteroid", Global.AsteroidSize.SMALL, position)
