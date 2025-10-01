extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.in_brume = true
		body.can_switch = false


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		body.in_brume = false
		body.can_switch = true
