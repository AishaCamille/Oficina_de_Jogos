extends CharacterBody2D

@export var acceleration:float =600
@export var max_speed:float= 200
@export var damp:float = 0.2
var screen:Vector2

func _ready() -> void:
	screen = get_viewport_rect().size
	
func _physics_process(delta: float) -> void:
	var v= Input.get_axis("ui_down", "ui_up")
	var dir = Vector2(0, -v)
	velocity +=dir.rotated(rotation) * acceleration * delta
	velocity = velocity.limit_length(max_speed)
	
	var collision = move_and_collide(velocity * delta)
	if(v == 0):
		velocity  = velocity.move_toward(Vector2.ZERO, damp)
	var rot = Input.get_axis("ui_left", "ui_right")
	rotate(3.14 * rot * delta)
	global_position.x = wrapf(global_position.x, 0, screen.x)
	global_position.x = wrapf(global_position.x, 0, screen.x)
		
		
		
		
		
