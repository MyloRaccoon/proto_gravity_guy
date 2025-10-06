extends Node

enum Cardinal {S, E, N, W}
enum Direction {LEFT, RIGHT}

var player_tcsn = preload("res://scenes/player.tscn")
var player: Player

func load_player():
	player = player_tcsn.instantiate()
	player.position = Vector2(-1, 0)
	get_tree().current_scene.add_child(player)

func _ready() -> void:
	load_player()
