extends Node2D

@onready var Rock = preload("res://scenes/Rock.tscn").instantiate()
@onready var MainScene = get_parent()
var lx_size = -300
var x_size = 400
var y_size = 100

var rng = RandomNumberGenerator.new()


func _on_timer_timeout() -> void:
	for i in range(MainScene.ore_spawns):
		var new_rock = Rock.duplicate()
		new_rock.gold_rocks()
		new_rock.position = Vector2(rng.randf_range(lx_size,x_size),rng.randf_range(-1*y_size,y_size))
		add_child(new_rock)
