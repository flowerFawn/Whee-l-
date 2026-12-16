extends Upgrade
class_name PushUpgrade

@export var push_multiplier_bonus:float

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	wheel.push_multiplier += push_multiplier_bonus
	return wheel
