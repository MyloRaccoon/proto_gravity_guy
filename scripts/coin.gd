extends Sprite2D
class_name Coin

@export var target: Node2D
@export var index: int
var speed: float

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var goal = target.position + index * 100 * (position - target.position).normalized()
	position = lerp(position, goal, 0.1)
