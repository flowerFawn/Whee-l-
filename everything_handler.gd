extends Node


@export var upgrades:UpgradeMenu
var current_game:World
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_upgrade_menu_started_game() -> void:
	var new_game:World = preload("uid://bb77iis2xj1mq").instantiate()
	add_child(new_game)
	new_game.finished.connect(back_to_upgrades)
	current_game = new_game
	current_game.wheel.set_wheel(upgrades.get_wheel_info())

func back_to_upgrades():
	current_game.queue_free()
	upgrades.visible = true
	
