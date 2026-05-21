extends Area2D

@export var speed:float
var dir = Vector2(0, -1)
var explosion = preload("res://cenas/explosion.tscn")


func _physics_process(delta: float) -> void:
	global_position += dir.rotated(global_rotation) * speed * delta
	pass

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	var exp = explosion.instantiate()
	exp.global_position = body.global_position
	get_tree().root.add_child(exp)
	body.queue_free()
	queue_free()
	
	
	pass # Replace with function body.
