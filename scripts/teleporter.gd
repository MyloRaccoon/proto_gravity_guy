extends Area2D

@export var dest_position: Vector2
@export var gravity_dir: Global.Cardinal
@export var enabled: bool = true
@export var appearing_speed = 1.0

@export_file() var dest_scene

var wanted_scale: Vector2
var enabling = false

func _process(_delta: float) -> void:
	if enabling:
		scale += (wanted_scale - scale).normalized() * appearing_speed
		if scale.length() >= wanted_scale.length():
			scale = wanted_scale
			enabling = false

func _ready() -> void:
	wanted_scale = scale
	if not enabled:
		hide()
		scale = Vector2.ZERO

func enable(speed = 1.0):
	appearing_speed = speed
	show()
	enabled = true
	enabling = true

func _on_body_entered(body: Node2D) -> void:
	if not enabled: return 
	if body is Player and not body.in_tp:
		body.pos_before_tp = body.position
		body.tp_pos = position
		body.in_tp = true
		await get_tree().create_timer(1).timeout
		Global.tp(dest_position, gravity_dir, dest_scene)
