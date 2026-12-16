extends Node2D
class_name FollowerCollection

func add_followers(grunk_count:int) -> void:
	var x_offset:int = -15
	var new_grunk:Node2D
	for i in range(0, grunk_count):
		new_grunk = preload("uid://vlnkpj2x2wqf").instantiate()
		add_child(new_grunk)
		new_grunk.position.x = x_offset
		x_offset -= 15
		
func set_visible_grunks(grunks:int) -> void:
	var grunk_followers:Array[Node2D]
	grunk_followers.assign(get_children())
	for i in range(0, len(grunk_followers)):
		grunk_followers[i].visible = false
	for i in range(0, grunks):
		grunk_followers[i].visible = true
