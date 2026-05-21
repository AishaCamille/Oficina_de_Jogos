extends Node2D

@export var asteroids:PackedScene

@export var time:float = 3
var count =0 

func _ready() -> void:
	#$Timer.stop()
	$Timer.wait_time= time 
	$Timer.autostart = true


func _on_timer_timeout() -> void:
	var clone = asteroids.instantiate()
	clone.global_position = global_position
	add_child(clone)
	pass # Replace with function body.
