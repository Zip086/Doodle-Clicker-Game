extends CharacterBody2D

const SPEED = 100.0
var mining = false


@export var goal = Vector2(0,0)


@onready var MainScene = get_parent().get_parent()

@onready var animated_sprite = $AnimatedSprite2D
@onready var UI = MainScene.get_node("UI")
@onready var MoneyLabel = UI.get_node("StickyNotes").get_node("MoneyLabel")

@onready var RockSpawner = MainScene.get_node("RockSpawner")
@onready var SlaveSpawner = get_parent()


var iron_value = 1
var gold_value = 5

var rng = RandomNumberGenerator.new()


func check_proximitiy():
	var x = false
	var y = false
	var variance = 2
	
	var distance = global_position - goal
	if abs(distance.x) <= variance:
		x = true
	if abs(distance.y) <= variance:
		y = true
	
	return [x,y]


var too_close_range = 10
var close_adjusting = false
func check_allies():
	if close_adjusting == false:
		var allies = SlaveSpawner.get_children()
		var too_close = false
		for slave in allies:
			if slave != self:
				var distance = global_position.distance_to(slave.global_position)
				var goal_distance = global_position.distance_to(goal)
				if distance <= too_close_range and goal_distance < 100:
					too_close = true
		if too_close == true:
			close_adjusting = true
			goal = global_position + Vector2(rng.randf_range(-50,50),rng.randf_range(-50,50))
	elif close_adjusting == true:
		var distance = global_position.distance_to(goal)
		if distance <= 10 or goal == Vector2(0,0):
			close_adjusting = false
			goal = Vector2(0,0)


func find_rock():
	if close_adjusting == false:
		var rocks = RockSpawner.get_children()
		var closest_rock = null
		var closest_distance = 99999999999
		for rock in rocks:
			if rock.name != "Timer" and rock.get_collision_layer_value(2) == true:
				var distance = global_position.distance_to(rock.global_position)
				if distance < closest_distance and rock.health >= rock.max_health:
					closest_rock = rock
					closest_distance = distance
		
		if closest_rock != null:
			goal = closest_rock.global_position
		else:
			goal = Vector2(0,0)

func _physics_process(_delta):
	# Get the input direction: -1, 0, 1
	var horizontal_direction = 0 #Input.get_axis("move_left", "move_right")
	var vertical_direction = 0 #Input.get_axis("move_up", "move_down")
	
	
	if mining == false:
		check_allies()
		find_rock()
	
	# Get the mouse goal direction: -1, 0, 1
	if goal != Vector2(0,0) and mining == false:
		if global_position.x < goal.x:
			horizontal_direction = 1
		elif global_position.x > goal.x:
			horizontal_direction = -1
		else:
			horizontal_direction = 0
		
		if global_position.y < goal.y:
			vertical_direction = 1
		elif global_position.y > goal.y:
			vertical_direction = -1
		else:
			vertical_direction = 0
		
		var prox = check_proximitiy()
		if prox[0] == true:
			horizontal_direction = 0
		if prox[1] == true:
			vertical_direction = 0
		
		if prox[0] == true and prox[1] == true:
			goal = Vector2(0,0)
	
	
	
	# Flip the Sprite
	if horizontal_direction > 0:
		animated_sprite.flip_h = false
	elif horizontal_direction < 0:
		animated_sprite.flip_h = true
	
	
	if mining == false:
		if horizontal_direction == 0 and vertical_direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("running")
	
	
	
	velocity.x = horizontal_direction * SPEED
	velocity.y = vertical_direction * SPEED
	
	var collision = move_and_collide(velocity * _delta)
	if collision:
		if collision.get_collider().get_parent() == RockSpawner:
			goal = Vector2(0,0)
			mining = true
			start_mining(collision.get_collider())


var current_mining_object = null
func start_mining(object):
	animated_sprite.play("mining")
	current_mining_object = object
	object.set_collision_layer_value(2, false)



func _on_animated_sprite_2d_animation_looped() -> void:
	if animated_sprite.get_animation() == "mining":
		if current_mining_object != null:
			current_mining_object.health -= 1
			current_mining_object.get_node("Timer").start()
			if current_mining_object.health <= 0:
				mining = false
				
				current_mining_object.get_paid()
				
				current_mining_object.queue_free()
				current_mining_object = null
		else:
			mining = false
