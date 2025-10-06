extends StaticBody2D

const GravityDir = Global.Cardinal

@export var gravity_dir: Global.Cardinal

@onready var collision = $CollisionShape2D
@onready var sprite = $Sprite2D

var active: bool = false

func _ready() -> void:
	match gravity_dir:
		GravityDir.S: rotation_degrees = 0
		GravityDir.E: rotation_degrees = -90
		GravityDir.N: rotation_degrees = 180
		GravityDir.W: rotation_degrees = -270

func _process(_delta: float) -> void:
	if not Global.player:
		return
	active = Global.player.gravity_dir == gravity_dir
	collision.disabled = !active
	sprite.modulate = Color('FFFFFF') if active else  Color('FFFFFF7d')
