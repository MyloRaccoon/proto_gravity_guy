extends Area2D

@onready var sprite = $Sprite2D

var frame = 0

func _process(_delta: float) -> void:
	frame += 1
	if frame == 2:
		sprite.flip_v = !sprite.flip_v
		frame = 0


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if body.dying: return
		body.kill()
