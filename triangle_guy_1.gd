extends CharacterBody2D

@onready var sprite = $Sprite2D

const GravityDir = Global.Cardinal
const Direction = Global.Direction

@export var gravity_dir: Global.Cardinal
@export var direction: Global.Direction

const SPEED: int = 300

var walking = true

func _ready() -> void:
	sprite.flip_h = direction == Direction.LEFT
	match gravity_dir:
		GravityDir.S: rotation_degrees = 0 
		GravityDir.E: rotation_degrees = 90 
		GravityDir.N: rotation_degrees = 180
		GravityDir.W: rotation_degrees = 270

func walk():
	match gravity_dir:
		GravityDir.S: velocity.x += -SPEED if direction == Direction.LEFT else SPEED
		GravityDir.E: velocity.y += -SPEED if direction == Direction.LEFT else SPEED
		GravityDir.N: velocity.x += -SPEED if direction == Direction.RIGHT else SPEED
		GravityDir.W: velocity.y += -SPEED if direction == Direction.RIGHT else SPEED

func _process(_delta: float) -> void:
	if walking:
		walk()
