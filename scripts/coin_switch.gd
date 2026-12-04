extends Area2D

@export var gravity_dir: Global.Cardinal

@onready var off: Sprite2D = $OFF
@onready var collision_shape_2d_2: CollisionShape2D = $CollisionShape2D2
var coin_tscn = preload("res://scenes/coin.tscn")

func _ready() -> void:
	if name in Global.coin_switchs:
		off.hide()
		collision_shape_2d_2.disabled = true

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if body.gravity_dir == gravity_dir and not name in Global.coin_switchs:
			off.hide()
			collision_shape_2d_2.disabled = true
			Global.coin_switchs.append(name)
			Global.add_coin(Global.coin_switchs.size())
