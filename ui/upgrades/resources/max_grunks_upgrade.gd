extends Upgrade
class_name MaxGrunksUpgrade

@export var bonus_grunks:int

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	wheel.max_grunks += bonus_grunks
	return wheel
