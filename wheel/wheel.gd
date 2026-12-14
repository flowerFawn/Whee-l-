extends CharacterBody2D
class_name Wheel

const SPEED = 300.0
const G = 9.8

signal air_score_changed(new_air_score:int)

@export var mass:int = 10
@export var push_force:int = 50

@export var score_per_air_second:float = 50


@export var grunk_line:Line2D
@export var wheel_sprite:Sprite2D
@export var camera:Camera2D
@export var followers:Node2D

const MAX_GRUNKS:int = 10

var grunk_count = 1:
	get:
		return grunk_count
	set(value):
		if value <= MAX_GRUNKS and value >= 0:
			grunk_count = value
			set_grunk_followers(grunk_count)

var was_in_air:bool = true
var acceleration:Vector2 #predelta
var floor_angle:float = 0

var air_time:float = 0
var air_score:float:
	get:
		return air_score
	set(value):
		air_score = value
		air_score_changed.emit(air_score)
		


func _ready() -> void:
	grunk_count = 2
	air_score_changed.connect(SignalBus.air_score_changed_recieved)

func _process(delta: float) -> void:
	grunk_line.add_point(Vector2(position.x, position.y + 50))
	var last_point_position:Vector2 = grunk_line.get_point_position(0)
	if last_point_position.distance_squared_to(global_position) >= (grunk_count * 50) ** 2:
		grunk_line.remove_point(0)
	wheel_sprite.rotation += velocity.x * 0.0001
	var target_zoom = min(1, 1.1 - (velocity.length() * 0.001))
	target_zoom = clamp(target_zoom, 0.5, 1)
	camera.zoom = camera.zoom.move_toward(Vector2(target_zoom, target_zoom), 0.5 * delta)
	
func set_grunk_followers(grunks:int) -> void:
	var grunk_followers:Array[Node2D]
	grunk_followers.assign(followers.get_children())
	for i in range(0, len(grunk_followers)):
		grunk_followers[i].visible = false
	for i in range(0, grunks):
		grunk_followers[i].visible = true
	
	

func _physics_process(delta: float) -> void:
	acceleration = Vector2.ZERO
	if is_on_floor():
		up_direction = get_floor_normal()
	if was_in_air and is_on_floor():
		air_time = 0
		Score.add_score(air_score)
		air_score = 0
		
		if velocity.x >= 0:
			velocity = up_direction.rotated(PI / 2) * velocity.length()
		else:
			velocity = up_direction.rotated(-PI / 2) * velocity.length()

	#else:
		#up_direction = Vector2.UP
	add_gravity()
	add_friction()
	if is_on_floor():
		add_push()
		add_snap()
		add_jump()
	else:
		air_time += delta
		air_score += delta * score_per_air_second
	was_in_air = not is_on_floor()
	velocity += acceleration * delta
		
	move_and_slide()



func add_gravity() -> void:
	acceleration += Vector2.DOWN * mass * G


func add_friction() -> void:
	#if not is_on_floor(): #air resistance
		#acceleration += -velocity * 0.05
	if is_on_floor():
		acceleration += -velocity * 0.2
		
func add_push() -> void:
	if Input.is_action_pressed("Push Left"):
		acceleration += Vector2.LEFT * push_force * grunk_count
		followers.scale.x = -1
	if Input.is_action_pressed("Push Right"):
		acceleration += Vector2.RIGHT * push_force * grunk_count
		followers.scale.x = 1
		
		
func add_jump() -> void:
	if Input.is_action_just_pressed("Jump"):
		acceleration += Vector2.UP * push_force * 150 * pow(grunk_count, 0.33)
		
func add_snap() -> void:
	acceleration += -up_direction * 1000
	#if was_in_air and is_on_floor():
		#acceleration += -up_direction * 10000
