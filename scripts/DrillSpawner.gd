extends Control

@export var max_drills = 5
@export var num_drills = 0

@onready var Drill = preload("res://scenes/Drill.tscn").instantiate()


func build_drill():
	if num_drills < max_drills:
		var new_drill = Drill.duplicate()
		new_drill.position = Vector2(0,(50 * num_drills))
		add_child(new_drill)
		
		num_drills += 1
