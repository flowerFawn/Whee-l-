extends Resource
class_name Upgrade

@export var icon:Texture2D

@export var cost:int

func upgrade_effect(wheel:WheelInfo) -> WheelInfo:
	return wheel
