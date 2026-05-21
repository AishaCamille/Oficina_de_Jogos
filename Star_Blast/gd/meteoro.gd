extends RigidBody2D

var dir:Vector2
var screen:Vector2

func _ready() -> void:
	screen = get_viewport_rect().size
	dir = Vector2(randf()*300-150, randf()*300-150)
	linear_velocity = dir
	angular_velocity = randf()*20.0-10.0
	
func _physics_process(delta: float) -> void:
	linear_velocity = dir
	global_position.x = wrapf(global_position.x, -70, screen.x+70)
	global_position.y=wrapf(global_position.y, -70, screen.y+70)
