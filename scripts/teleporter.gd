extends Area2D

@export var dest_position: Vector2
@export var gravity_dir: Global.Cardinal
@export_file() var dest_scene


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.pos_before_tp = body.position
		body.tp_pos = position
		body.in_tp = true
		await get_tree().create_timer(1).timeout
		Global.tp(dest_position, gravity_dir, dest_scene)
