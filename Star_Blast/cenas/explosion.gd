extends Node2D

@export var speed:float
var dir:Vector2 = Vector2(0,-1)
var explosion = preload("res://cenas/explosion.tscn")

func _physics_process(delta: float) -> void:
	global_position +=dir.rotated(global_rotation) * speed * delta
	pass
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
