extends Sprite2D

@export var speed: int

func _ready() -> void:
	texture = load("res://assets/ITEMS/teleporter" + str(speed) + ".png")
	
func _process(_delta: float) -> void:
	rotation_degrees += speed 
