extends Upgrade
class_name StartGrunksUpgrade

@export var bonus_grunks:int

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	wheel.start_grunks += bonus_grunks
	return wheel
