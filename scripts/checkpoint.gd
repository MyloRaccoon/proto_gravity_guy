extends Area2D
class_name Checkpoint

@export var gravity_dir: Global.Cardinal

@onready var flag = $flag_spr
@onready var id = get_parent().name + "_" + name

const SPEED = 5
const enabled_pos = Vector2(43, -127)
const disabled_pos = Vector2(3, -90)

enum States {DISABLED, ENABLING, ENABLED}
var state: States = States.DISABLED

func enable():
	state = States.ENABLED
	flag.position = enabled_pos

func disable():
	state = States.DISABLED
	flag.position = disabled_pos

func _process(_delta: float) -> void:
	if state == States.ENABLING:
		flag.position += (enabled_pos - disabled_pos).normalized() * SPEED
		if abs(flag.position - enabled_pos) <= Vector2(SPEED, SPEED):
			enable()

func _on_body_entered(body: Node2D) -> void:
	if body is Player and state == States.DISABLED:
		state = States.ENABLING
		Global.last_check_point = position
		Global.last_check_point_dir = gravity_dir
		#Global.checkpoints.append(id)

func _ready() -> void:
	if id in Global.checkpoints:
		enable()
