extends Node2D

@onready var laser= load("res://cenas/laser.tscn")

func _process(delta: float) -> void:
	if (Input.is_action_just_pressed('ui_accept')):
		var clone = laser.instantiate() 
		clone.global_position= global_position
		clone.global_rotation = global_rotation
		get_tree().root.add_child(clone)
		$AudioStreamPlayer2D.play()
		
