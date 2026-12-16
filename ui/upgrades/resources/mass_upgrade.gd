extends Upgrade
class_name MassChangeUpgrade

@export var mass_change:int

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	wheel.mass += mass_change
	return wheel
