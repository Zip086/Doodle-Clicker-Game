extends Node2D

@export var money = 100000
@export var slaves = 0
@export var ore_spawns = 1

@export var gold_unlocked = false
@export var sapphire_unlocked = false
@export var emerald_unlocked = false
@export var ruby_unlocked = false

@export var gold_chance = 0
@export var sapphire_chance = 0
@export var emerald_chance = 0
@export var ruby_chance = 0

@onready var SlaveSpawner = $SlaveSpawner
@onready var DrillSpawner = $DrillSpawner

@onready var UI = $UI
@onready var MoneyLabel = UI.get_node("StickyNotes/MoneyLabel")
@onready var SlaveButton = UI.get_node("StickyNote/Button")
@onready var OreButton = UI.get_node("OreSpawnPaper/Button")
@onready var OreUnlockButton = UI.get_node("OreUnlockPaper/Button")
@onready var DrillBuyButton = UI.get_node("DrillBuyPaper/Button")

func _ready():
	MoneyLabel.text = "$" + str(money)
	SlaveButton.text = "Hire Slave\n$" + str(slave_cost)
	OreButton.text = "Increase\nSpawn Rate ("+str(ore_spawns)+")\n$" + str(ore_cost)
	refresh_ore_unlock_colors()
	if DrillSpawner.num_drills < DrillSpawner.max_drills:
		DrillBuyButton.text = "Buy Drill\n$" + str(drill_cost)


var base_slave_cost = 10
var slave_cost = base_slave_cost
func _on_slave_button_pressed() -> void:
	if money >= slave_cost:
		money -= slave_cost
		MoneyLabel.text = "$" + str(money)
		
		slaves += 1
		slave_cost += base_slave_cost * slaves
		SlaveButton.text = "Hire Slave\n$" + str(slave_cost)
		
		SlaveSpawner.hire_slave()


var base_ore_cost = 25
var ore_cost = base_ore_cost
func _on_ore_button_pressed() -> void:
	if money >= ore_cost:
		money -= ore_cost
		MoneyLabel.text = "$" + str(money)
		
		ore_spawns += 1
		ore_cost += base_ore_cost * ore_spawns
		OreButton.text = "Increase\nSpawn Rate ("+str(ore_spawns)+")\n$" + str(ore_cost)




var ore_buy_colors = {
	"font_color" : "ba9d00",
	"font_hover" : "c5a600",
	"font_pressed" : "9d8500"
}

var gold_colors = {
	"font_color" : "ba9d00",
	"font_hover" : "c5a600",
	"font_pressed" : "9d8500"
}
var sapphire_colors = {
	"font_color" : "312dff",
	"font_hover" : "4763ff",
	"font_pressed" : "2800e3"
}
var emerald_colors = {
	"font_color" : "00bb49",
	"font_hover" : "00cc51",
	"font_pressed" : "00a640"
}
var ruby_colors = {
	"font_color" : "bd0000",
	"font_hover" : "dc0000",
	"font_pressed" : "940000"
}
var black_colors = {
	"font_color" : "000000",
	"font_hover" : "000000",
	"font_pressed" : "000000"
}

var gold_unlock_cost = 30
var sapphire_unlock_cost = 100
var emerald_unlock_cost = 500
var ruby_unlock_cost = 2500
func _on_ore_unlock_button_pressed() -> void:
	if gold_unlocked == false:
		if money >= gold_unlock_cost:
			money -= gold_unlock_cost
			MoneyLabel.text = "$" + str(money)
			
			gold_unlocked = true
			gold_chance = 10
			OreUnlockButton.text = "Unlock\nSapphire Rocks\n$" + str(sapphire_unlock_cost)
			
			ore_buy_colors = sapphire_colors
			refresh_ore_unlock_colors()
	elif sapphire_unlocked == false:
		if money >= sapphire_unlock_cost:
			money -= sapphire_unlock_cost
			MoneyLabel.text = "$" + str(money)
			
			sapphire_unlocked = true
			gold_chance = 25
			sapphire_chance = 10
			OreUnlockButton.text = "Unlock\nEmerald Rocks\n$" + str(emerald_unlock_cost)
			
			ore_buy_colors = emerald_colors
			refresh_ore_unlock_colors()
	elif emerald_unlocked == false:
		if money >= emerald_unlock_cost:
			money -= emerald_unlock_cost
			MoneyLabel.text = "$" + str(money)
			
			emerald_unlocked = true
			gold_chance = 50
			sapphire_chance = 25
			emerald_chance = 10
			OreUnlockButton.text = "Unlock\nRuby Rocks\n$" + str(ruby_unlock_cost)
			
			ore_buy_colors = ruby_colors
			refresh_ore_unlock_colors()
	elif ruby_unlocked == false:
		if money >= ruby_unlock_cost:
			money -= ruby_unlock_cost
			MoneyLabel.text = "$" + str(money)
			
			ruby_unlocked = true
			gold_chance = 80
			sapphire_chance = 50
			emerald_chance = 25
			ruby_chance = 10
			OreUnlockButton.text = "We ran\noutta rocks\n:("
			
			ore_buy_colors = black_colors
			refresh_ore_unlock_colors()

func refresh_ore_unlock_colors():
	OreUnlockButton.add_theme_color_override("font_color", ore_buy_colors["font_color"])
	OreUnlockButton.add_theme_color_override("font_focus_color", ore_buy_colors["font_color"])
	OreUnlockButton.add_theme_color_override("font_hover_color", ore_buy_colors["font_hover"])
	OreUnlockButton.add_theme_color_override("font_pressed_color", ore_buy_colors["font_pressed"])


var base_drill_cost = 250
var drill_cost = 250
func _on_drill_button_pressed() -> void:
	if DrillSpawner.num_drills < DrillSpawner.max_drills:
		if money >= drill_cost:
			money -= drill_cost
			MoneyLabel.text = "$" + str(money)
			
			DrillSpawner.build_drill()
			
			if DrillSpawner.num_drills < DrillSpawner.max_drills:
				drill_cost = base_drill_cost * (DrillSpawner.num_drills + 1) * 2
				DrillBuyButton.text = "Buy Drill\n$" + str(drill_cost)
			else:
				DrillBuyButton.text = "Drills\nMaxed Out!"
