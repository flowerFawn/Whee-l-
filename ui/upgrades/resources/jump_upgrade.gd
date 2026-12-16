extends Upgrade
class_name JumpUpgrade

@export var jump_force_multiplier:float

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	wheel.jump_multiplier += jump_force_multiplier
	return wheel
