extends Area2D

@onready var timer = $Timer

var is_active: bool = true

func switch_active(boolean: bool) -> void:
	is_active = boolean
	modulate = Color("ffffffff") if is_active else Color("3535354d")

func _on_body_entered(body: Node2D) -> void:
	if body is Player and is_active and not body.can_rotate_gravity:
		body.can_rotate_gravity = true
		switch_active(false)
		timer.start()

func _on_timer_timeout() -> void:
	switch_active(true)
