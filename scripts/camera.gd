extends Camera2D

@onready var player: Player = get_parent()
var wanted_offset
@export var smooth_speed = 300
@export var distance = 200

func _process(delta: float) -> void:
	var wanted_pos = Vector2.ZERO
	
	if not (player.in_tp or player.dying):
		if Input.is_action_pressed("look_up"):
			wanted_pos += Vector2.UP.rotated(player.rotation) * distance
		if Input.is_action_pressed("look_down"):
			wanted_pos += Vector2.DOWN.rotated(player.rotation) * distance
		if Input.is_action_pressed("look_right") or Input.is_action_pressed("right"):
			wanted_pos += Vector2.RIGHT.rotated(player.rotation) * distance
		if Input.is_action_pressed("look_left") or Input.is_action_pressed("left"):
			wanted_pos += Vector2.LEFT.rotated(player.rotation) * distance

	offset = offset.move_toward(wanted_pos, smooth_speed * delta)
