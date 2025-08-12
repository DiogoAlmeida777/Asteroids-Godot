extends Node2D
class_name SaucerSpawner

@export var saucer : PackedScene
@onready var spawntimer := $SpawnTimer
var screensize : Vector2
var can_spawn : bool
var smallsaucer_probability : float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	can_spawn = true
	screensize = get_viewport_rect().size
	spawntimer.wait_time = 40
	spawntimer.start()
	Global.saucer_got_killed.connect(activate_spawning)
	Global.spawn_small_saucers_only.connect(on_spawn_small_saucers_only,CONNECT_ONE_SHOT)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can_spawn and spawntimer.is_stopped():
		if randf() <= smallsaucer_probability:
			spawn_saucer(Global.SaucerSize.SMALL)
		else:
			spawn_saucer(Global.SaucerSize.BIG)
		
		spawntimer.start()


func spawn_saucer(size: Global.SaucerSize):
	var new_saucer:Saucer = saucer.instantiate()
	new_saucer.set_saucer_size(size)
	var h_dir :int = [-1,1].pick_random()
	new_saucer.horizontal_direction = h_dir
	if h_dir == 1:
		new_saucer.global_position = Vector2(0,randf_range(0,screensize.y))
	else:
		new_saucer.global_position = Vector2(screensize.x,randf_range(0,screensize.y))
	add_child(new_saucer)
	can_spawn = false


func _on_spawn_timer_timeout() -> void:
	spawntimer.wait_time = randf_range(5,20)

func activate_spawning():
	can_spawn = true

func on_spawn_small_saucers_only()->void:
	smallsaucer_probability = 1
