extends CharacterBody2D

const SPEED = 100.0
var mining = false


@export var goal = Vector2(0,0)


@onready var MainScene = get_parent()

@onready var animated_sprite = $AnimatedSprite2D
@onready var UI = MainScene.get_node("UI")
@onready var MoneyLabel = UI.get_node("StickyNotes").get_node("MoneyLabel")

@onready var RockSpawner = MainScene.get_node("RockSpawner")


var iron_value = 1
var gold_value = 5



func check_proximitiy():
	var x = false
	var y = false
	var variance = 2
	
	var distance = position - goal
	if abs(distance.x) <= variance:
		x = true
	if abs(distance.y) <= variance:
		y = true
	
	return [x,y]



func _input(event: InputEvent):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT :
			var camera = get_viewport().get_camera_2d()
			goal = camera.get_global_mouse_position()

func _physics_process(_delta):
	# Get the input direction: -1, 0, 1
	var horizontal_direction = 0 #Input.get_axis("move_left", "move_right")
	var vertical_direction = 0 #Input.get_axis("move_up", "move_down")
	
	# Get the mouse goal direction: -1, 0, 1
	if goal != Vector2(0,0) and mining == false:
		if position.x < goal.x:
			horizontal_direction = 1
		elif position.x > goal.x:
			horizontal_direction = -1
		else:
			horizontal_direction = 0
		
		if position.y < goal.y:
			vertical_direction = 1
		elif position.y > goal.y:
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
