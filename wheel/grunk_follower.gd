extends Node2D

@export var ray:RayCast2D
@export var sprite:Sprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray.is_colliding():
		sprite.global_position = ray.get_collision_point()
