extends Node

signal changed_zone

enum Cardinal {S, E, N, W}
enum Direction {LEFT, RIGHT}

var player_tcsn = preload("res://scenes/player.tscn")
var player: Player

var trans_tscn = preload("res://scenes/transition.tscn")
var trans: Transition

var last_check_point
var last_check_point_dir

var coin_tscn = preload("res://scenes/coin.tscn")
var coin_switchs = []

var hubTeleporter := 0

var timer: float = 0.0
var timer_runnig = true

func add_coin(index):
	var coin: Coin = coin_tscn.instantiate()
	coin.target = player
	coin.index = index
	get_tree().current_scene.add_child(coin)

func get_coins() -> Array[Coin]:
	var res: Array[Coin] = []
	for child in get_tree().current_scene.get_children():
		if child is Coin:
			res.append(child)
	return res

var save_files = {
	'A': Save.new('A'),
	'B': Save.new('B'),
	'C': Save.new('C'),
}

func initiate_save_file(save_name: String):
	var save = save_files[save_name]
	ResourceSaver.save(save, 'res://saves/save'+save_name+'.tres')

func get_save_file(save_name: String):
	var path = 'res://saves/save'+save_name+'.tres'
	if ResourceLoader.exists(path):
		return ResourceLoader.load(path)

func _process(_delta: float) -> void:
	if timer_runnig:
		await get_tree().create_timer(0.1).timeout
		timer += 0.1

func _on_node_added(node):
	if node == get_tree().current_scene:
		changed_zone.emit()

func load_player(position: Vector2, gravity_dir: Cardinal):
	last_check_point = position
	last_check_point_dir = gravity_dir
	if player:
		player.queue_free()
	player = player_tcsn.instantiate()
	player.position = position
	player.set_gravity(gravity_dir)
	player.velocity = Vector2.ZERO
	get_tree().current_scene.add_child(player)

func _ready() -> void:
	var current_scene = get_tree().current_scene
	if current_scene is Map:
		load_player(current_scene.spawn_point, current_scene.gravity_dir)
	get_tree().node_added.connect(_on_node_added)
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

func tp(position: Vector2, gravity_dir: Cardinal, scene):
	var n_coins = get_coins().size()
	await trans_out()
	get_tree().change_scene_to_file(scene)
	await changed_zone
	load_player(position, gravity_dir)
	await trans_in()
	if Global.hubTeleporter < 4:
		for i in range(n_coins):
			add_coin(i+1)
