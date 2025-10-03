extends Area2D

const GravityDir = Global.Cardinal
@export var gravity_dir: GravityDir

@onready var sprite = $Sprite2D

func _ready() -> void:
	match gravity_dir:
		GravityDir.S: sprite.rotation_degrees = 0
		GravityDir.E: sprite.rotation_degrees = -90
		GravityDir.N: sprite.rotation_degrees = 180
		GravityDir.W: sprite.rotation_degrees = -270
	sprite.texture_scale = scale


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.can_switch = false
