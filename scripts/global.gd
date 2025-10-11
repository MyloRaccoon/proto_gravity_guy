extends Node

signal changed_zone

enum Cardinal {S, E, N, W}
enum Direction {LEFT, RIGHT}

var player_tcsn = preload("res://scenes/player.tscn")
var player: Player

var trans_tscn = preload("res://scenes/transition.tscn")
var trans: Transition

var last_check_point

var checkpoints = []

func _on_node_added(node):
	if node == get_tree().current_scene:
		changed_zone.emit()

func load_player(position: Vector2):
	last_check_point = position
	player = player_tcsn.instantiate()
	player.position = position
	get_tree().current_scene.add_child(player)

func _ready() -> void:
	var current_scene = get_tree().current_scene
	if current_scene is Map:
		get_tree().node_added.connect(_on_node_added)
		load_player(current_scene.spawn_point)
		call_deferred("add_transition")
	
func add_transition():
	trans = trans_tscn.instantiate()
	get_tree().root.add_child(trans)

func trans_in():
	trans.trans_in()
	await trans.transition_finished

func trans_out():
	trans.trans_out()
	await trans.transition_finished

func tp(position: Vector2, scene):
	await trans_out()
	get_tree().change_scene_to_file(scene)
	await changed_zone
	load_player(position)
	await trans_in()
