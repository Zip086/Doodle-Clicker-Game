extends Node2D

@onready var Slave = preload("res://scenes/Hired Dude.tscn").instantiate()

var x_size = 400
var y_size = 100

var rng = RandomNumberGenerator.new()


func hire_slave():
	var new_slave = Slave.duplicate()
	new_slave.position = Vector2(rng.randf_range(-1*x_size,x_size),rng.randf_range(-1*y_size,y_size))
	add_child(new_slave)
