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

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group('player_brumebox'):
		var player = area.get_parent()
		player.can_switch = false
		player.in_brume = true
		player.set_gravity(gravity_dir)


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group('player_brumebox'):
		var player = area.get_parent()
		player.in_brume = false
		player.can_switch = true
