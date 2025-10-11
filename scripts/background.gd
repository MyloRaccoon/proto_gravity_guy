extends Parallax2D

@export var top_limit: float = -100000.0
@export var bottom_limit: float = 100000.0
@export var right_limit: float = 100000.0
@export var left_limit: float = -100000.0

func _ready() -> void:
	scroll_offset = Vector2(-1.0, 0.0)

func _process(_delta: float) -> void:
	var player = Global.player
	if not player == null:
		if player.position.x >= right_limit or player.position.x <= left_limit or player.position.y >= bottom_limit or player.position.y <= top_limit:
			modulate -= Color8(1, 1, 1, 0)
		elif modulate != Color8(255, 255, 255):
			modulate += Color8(1, 1, 1)
