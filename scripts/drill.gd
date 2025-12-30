extends CharacterBody2D

@export var income = 1
@export var level = "Iron"


@onready var MainScene = get_parent().get_parent()

@onready var animated_sprite = $AnimatedSprite2D
@onready var UI = MainScene.get_node("UI")

@onready var DrillSpawner = get_parent()
@onready var UpgradeButton = $Button/UpgradeButton



func _ready():
	UpgradeButton.text = "Upgrade $" + str(upgrade_cost)

func update_income():
	if level == "Iron":
		income = 1
		animated_sprite.play("Iron")
	elif level == "Gold":
		income = 5
		animated_sprite.play("Gold")
	elif level == "Sapphire":
		income = 10
		animated_sprite.play("Sapphire")
	elif level == "Emerald":
		income = 25
		animated_sprite.play("Emerald")
	elif level == "Ruby":
		income = 50
		animated_sprite.play("Ruby")

func _on_money_animation_animation_looped() -> void:
	MainScene.money += income
	MainScene._ready()


func _on_button_pressed() -> void:
	if UpgradeButton.visible == false:
		UpgradeButton.visible = true
	elif UpgradeButton.visible == true:
		UpgradeButton.visible = false


var base_upgrade_cost = 100
var upgrade_cost = 100
func _on_upgrade_button_pressed() -> void:
	if MainScene.money >= upgrade_cost:
		UpgradeButton.visible = false
		MainScene.money -= upgrade_cost
		MainScene._ready()
		
		if level == "Iron":
			level = "Gold"
			upgrade_cost = 500
			_ready()
		elif level == "Gold":
			level = "Sapphire"
			upgrade_cost = 1500
			_ready()
		elif level == "Sapphire":
			level = "Emerald"
			upgrade_cost = 5000
			_ready()
		elif level == "Emerald":
			level = "Ruby"
			upgrade_cost = 0
			UpgradeButton.text = "Maxed Out!"
		
		update_income()
