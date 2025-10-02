extends Sprite2D

@onready var player: Player = get_parent()

func _process(_delta: float) -> void:
	var velocity = player.velocity.normalized()
	match player.gravity_dir:
		Global.GravityDir['S']: position = velocity.rotated(0).round() * 100
		Global.GravityDir['E']: position = velocity.rotated(90).round() * 100
		Global.GravityDir['N']: position = velocity.rotated(180).round() * 100
		Global.GravityDir['W']: position = velocity.rotated(270).round() * 100
	
