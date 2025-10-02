extends Area2D

@onready var bar_sprite = $bar

var is_active: bool = false

func switch_active():
	is_active = !is_active
	bar_sprite.flip_h = is_active
	bar_sprite.position.x = 40 if is_active else -40

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		switch_active()
		body.switch_dir = Global.SwitchDir['LEFT'] if is_active else Global.SwitchDir['RIGHT']
