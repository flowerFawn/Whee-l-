extends Button
class_name UpgradeButton

@export var upgrade:Upgrade

var locked:bool = true
var enabled:bool = false

func _ready() -> void:
	icon = upgrade.icon
	text = str(upgrade.cost)
	modulate = Color.BLACK

func _on_pressed() -> void:
	if locked and Score.science_points >= upgrade.cost: #buy
		Score.science_points -= upgrade.cost
		locked = false
		enabled = true
		modulate = Color(0.5, 0.5, 0.5, 0.8)
	elif enabled:
		enabled = false
		modulate = Color.WHITE
	elif not enabled and not locked:
		enabled = true
		modulate = Color(0.5, 0.5, 0.5, 0.8)
