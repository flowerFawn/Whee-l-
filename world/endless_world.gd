extends StaticBody2D


var perlin_noise:FastNoiseLite = FastNoiseLite.new()

@export var wheel:Wheel

@export var amplitude:float = 4000
@export var frequency:float = 0.01


var currently_created_x:int = 0
var last_point:Vector2 = Vector2.ZERO

func _ready() -> void:
	perlin_noise.noise_type = FastNoiseLite.TYPE_PERLIN
	perlin_noise.seed = randi()
	generate_world()
	
	
func _process(delta: float) -> void:
	if wheel.global_position.x >= currently_created_x - 3000:
		generate_segment()

func generate_world() -> void:
	var segment_height:float
	var new_point:Vector2
	var backwards_x:int
	for n in range(50):
		generate_segment()
	
	var backwards_last_point = Vector2.ZERO
	backwards_x = 0
	for n in range(50):
		backwards_x -= 50
		segment_height = perlin_noise.get_noise_1d(backwards_x * frequency)
		segment_height *= amplitude 
		new_point = Vector2(backwards_x, segment_height)
		create_full_segment(backwards_last_point, new_point)
		backwards_last_point = new_point
		
		
func generate_segment() -> void:
	var r:float = randf()
	var segment_height:float = perlin_noise.get_noise_1d(currently_created_x * frequency)
	segment_height *= amplitude 
	var new_point = Vector2(currently_created_x, segment_height)
	create_full_segment(last_point, new_point)
	if r < 0.01:
		create_grunk(new_point)
	elif r < 0.05:
		create_raptor(new_point)
	elif r < 0.8:
		create_common_obstacle(new_point)
	elif r < 0.9:
		create_uncommon_obstacle(new_point)
	last_point = new_point
	currently_created_x += 50
	
	
func create_full_segment(start:Vector2, end:Vector2) -> void:
	create_segment(start, end)
	create_visual_segment(start, end)
	
func create_segment(start:Vector2, end:Vector2) -> void:
	var new_collision:CollisionShape2D = CollisionShape2D.new()
	var new_segment:SegmentShape2D = SegmentShape2D.new()
	new_segment.a = Vector2.ZERO
	new_segment.b = end - start
	new_collision.shape = new_segment
	add_child(new_collision)
	new_collision.position = start
	
func create_visual_segment(start:Vector2, end:Vector2) -> void:
	var new_polygon:Polygon2D = Polygon2D.new()
	var low_end:Vector2 = Vector2(end.x, end.y + 1500)
	var low_start:Vector2 = Vector2(start.x, start.y + 1500)
	new_polygon.polygon = PackedVector2Array([start, end, low_end, low_start])
	new_polygon.color = Color.BURLYWOOD
	add_child(new_polygon)
	
func create_grunk(given_position:Vector2) -> void:
	var new_grunk:Area2D = preload("uid://cd3hnv83dshaa").instantiate()
	add_child(new_grunk)
	new_grunk.position = given_position
	
func create_raptor(given_position:Vector2) -> void:
	var new_raptor:Area2D = preload("uid://be7cqrt8fq4ol").instantiate()
	add_child(new_raptor)
	new_raptor.position = given_position
	
func create_common_obstacle(given_position:Vector2) -> void:
	var new_obstacle:Area2D = preload("uid://csa51ctmh2fsx").instantiate()
	add_child(new_obstacle)
	new_obstacle.position = given_position
	
func create_uncommon_obstacle(given_position:Vector2) -> void:
	var new_obstacle:Area2D = preload("uid://dyx8nefmypkai").instantiate()
	add_child(new_obstacle)
	new_obstacle.position = given_position
