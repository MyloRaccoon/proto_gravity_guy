extends Camera2D

@onready var player: Player = get_parent()
var wanted_pos
@export var smooth_speed = 300
@export var distance = 200

func _process(delta: float) -> void:
	var velocity = player.velocity.normalized()
	match player.gravity_dir:
		Global.GravityDir['S']: wanted_pos = velocity.rotated(0).round() * distance
		Global.GravityDir['E']: wanted_pos = velocity.rotated(90).round() * distance
		Global.GravityDir['N']: wanted_pos = velocity.rotated(90).round().rotated(90).round() * distance
		Global.GravityDir['W']: wanted_pos = velocity.rotated(90).round().rotated(90).round().rotated(90).round() * distance
		# 									doing this shit ^ cause godot can't properly rotate (1,0) 180 degrees
	position = position.move_toward(wanted_pos, smooth_speed * delta)
