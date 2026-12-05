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
		var player: Player = area.get_parent()
		player.brumes += 1
		if player.gravity_dir != gravity_dir:
			player.set_gravity(gravity_dir)


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group('player_brumebox'):
		var player = area.get_parent()
		player.brumes -= 1
