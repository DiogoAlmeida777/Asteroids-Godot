extends Node
class_name  OtherSideSpawning

var parent: Node
var screen_size : Vector2

func _ready() -> void:
	parent = get_parent()
	screen_size = parent.get_viewport_rect().size

func _process(delta: float) -> void:
	parent.position.x = wrapf(parent.position.x,0,screen_size.x)
	parent.position.y = wrapf(parent.position.y,0,screen_size.y)
