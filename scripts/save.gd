@tool
extends PackedDataContainer
class_name Save

@export var name: String

@export var map_path: String
@export var player_position: Vector2

func _init(name_param: String) -> void:
	name = name_param
	map_path = "res://scenes/intro.tscn"
	player_position = Vector2(683.0, 431.0)

func update(map_path_param: String, player_position_param: Vector2) -> void:
	map_path = map_path_param
	player_position = player_position_param
