extends Sprite2D

@export var neutral_rot: int
@export var walk_init_rot: int
@export var walk_speed: int
@export var jump_rot: int
@export var fall_rot: int

var walking = false
var jumping = false
var falling = false
var last_walking = false

func _process(_delta: float) -> void:
	if jumping:
		rotation_degrees = jump_rot
		return
	
	if falling:
		rotation_degrees = fall_rot
		return
	
	if last_walking != walking:
		rotation_degrees = walk_init_rot
	
	if walking:
		rotation_degrees += walk_speed
	else:
		rotation_degrees = neutral_rot
	last_walking = walking
