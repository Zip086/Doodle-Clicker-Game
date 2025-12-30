extends CharacterBody2D

@export var max_health = 3
@export var health = 3
@export var type = "Iron"
@export var value = 1

@onready var animated_sprite = $AnimatedSprite2D
@onready var MainScene = get_node("/root").get_node("MainScene")

var rng = RandomNumberGenerator.new()

func get_paid():
	if type == "Iron":
		MainScene.money += value
	elif type == "Gold":
		MainScene.money += value * 5
	elif type == "Sapphire":
		MainScene.money += value * 10
	elif type == "Emerald":
		MainScene.money += value * 25
	elif type == "Ruby":
		MainScene.money += value * 50
	MainScene._ready()


func gold_rocks():
	if not animated_sprite or not MainScene:
		await ready
	var dice_roll = rng.randf_range(1,100)
	if MainScene.gold_unlocked == true:
		if dice_roll <= MainScene.gold_chance:
			animated_sprite.play("Gold")
			type = "Gold"
			max_health = 4
			health = 4
	if MainScene.sapphire_unlocked == true:
		if dice_roll <= MainScene.sapphire_chance:
			if not animated_sprite:
				await ready
			animated_sprite.play("Sapphire")
			type = "Sapphire"
			max_health = 5
			health = 5
	if MainScene.emerald_unlocked == true:
		if dice_roll <= MainScene.emerald_chance:
			if not animated_sprite:
				await ready
			animated_sprite.play("Emerald")
			type = "Emerald"
			max_health = 6
			health = 6
	if MainScene.ruby_unlocked == true:
		if dice_roll <= MainScene.ruby_chance:
			if not animated_sprite:
				await ready
			animated_sprite.play("Ruby")
			type = "Ruby"
			max_health = 7
			health = 7


func _on_timer_timeout() -> void:
	if get_collision_layer_value(2) == false:
		set_collision_layer_value(2, true)
