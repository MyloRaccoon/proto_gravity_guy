extends CharacterBody2D
class_name Player

@onready var sprite = $sprite
@onready var spr_body = $sprite/Body
@onready var spr_rleg = $sprite/R_Leg
@onready var spr_lleg = $sprite/L_Leg
@onready var coyotee_timer = $CoyoteeTimer
@onready var collision = $CollisionShape2D

const SPEED = 1000
const GRAVITY = 50
const JUMP_SPEED = 1000
const MAX_VELOCITY = 2600
const MAX_JUMP_FRAME = 20

const GravityDir = Global.Cardinal
const SwitchDir = Global.Direction

@export var gravity_dir: GravityDir
@export var switch_dir: SwitchDir

var switching = false
var can_switch = true
var rot_goal = 0
var jump_frame = 0
var jumping = false
var walking = 0
var brumes = 0
var last_is_on_floor = false
var coyotee_time = false

var in_tp = false
var tp_pos = Vector2.ZERO
var pos_before_tp = Vector2.ZERO

var dying = false

func is_in_brume() -> bool:
	return brumes > 0

func _physics_process(_delta: float) -> void:
	
	if in_tp or dying:
		return
	
	if last_is_on_floor != is_on_floor():
		coyotee_time = true
		coyotee_timer.start()
	
	if switching:
		can_switch = false
		jumping = false
		velocity = Vector2.ZERO
		match switch_dir:
			SwitchDir.LEFT: 
				rotation_degrees -= 5
				if rotation_degrees <= rot_goal:
					rotation_degrees = rot_goal
					switching = false
			SwitchDir.RIGHT: 
				rotation_degrees += 5
				if rotation_degrees >= rot_goal:
					rotation_degrees = rot_goal
					switching = false
	
	if not is_on_floor():
		apply_gravity()
	
	if is_on_floor() and (not switching) and (not is_in_brume()):
		can_switch = true
		
	if not switching:
		if jumping:
			if Input.is_action_pressed("ui_up") and jump_frame < MAX_JUMP_FRAME:
				jump_frame += 1
				apply_jump()
			else:
				jumping = false
		
		move()
	
	clamp_velocity()
	
	move_and_slide()

func _process(_delta: float) -> void:
	if dying:
		sprite.skew += 5
		return
	
	var crouching = Input.is_action_pressed('ui_down') and is_on_floor()
	spr_body.scale.y = 0.37 if crouching else 1.0
	spr_body.position.y = 18.75 if crouching else -11.5
	collision.scale.y = 0.37 if crouching else 1.0
	collision.position.y = 38.0 if crouching else .0
	
	sprite.modulate = Color8(255, 255, 255) if can_switch else Color8(255, 140, 255)
	spr_body.flip_v = switch_dir == SwitchDir['LEFT']
	if walking == 1:
		spr_body.flip_h = false
		spr_lleg.flip_h = false
		spr_rleg.flip_h = false
		spr_rleg.walk_init_rot = -60
		spr_lleg.walk_init_rot = 60
		spr_rleg.jump_rot = 0
		spr_lleg.jump_rot = 135
		spr_rleg.walk_speed = 10
		spr_lleg.walk_speed = 10
	elif walking == -1:
		spr_body.flip_h = true
		spr_lleg.flip_h = true
		spr_rleg.flip_h = true
		spr_rleg.walk_init_rot = 60
		spr_lleg.walk_init_rot = -60
		spr_rleg.jump_rot = 35
		spr_lleg.jump_rot = 180
		spr_rleg.walk_speed = -10
		spr_lleg.walk_speed = -10
	spr_lleg.jumping = (not is_on_floor()) and (not is_falling())
	spr_rleg.jumping = (not is_on_floor()) and (not is_falling())
	spr_lleg.falling = is_falling()
	spr_rleg.falling = is_falling()
	spr_lleg.walking = walking != 0
	spr_rleg.walking = walking != 0
	
	if in_tp:
		rotation_degrees += 6
		spr_body.rotation_degrees -= 10
		spr_rleg.rotation_degrees -= 10
		spr_lleg.rotation_degrees += 10
		position += (tp_pos - pos_before_tp).normalized()
		sprite.scale -= Vector2(.01, .01)
		

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and can_switch:
		switch_gravity()
	if event.is_action_pressed("ui_up") and (is_on_floor() or coyotee_time) and not switching:
		jump()

func clamp_velocity():
	if velocity.x > MAX_VELOCITY:
		velocity.x = MAX_VELOCITY
	if velocity.x < -MAX_VELOCITY:
		velocity.x = -MAX_VELOCITY
	if velocity.y > MAX_VELOCITY:
		velocity.y = MAX_VELOCITY
	if velocity.y < -MAX_VELOCITY:
		velocity.y = -MAX_VELOCITY

func switch_gravity():
	switching = true
	can_switch = false
	match switch_dir:
		SwitchDir["LEFT"]: 
			rot_goal += 90
			var change_chart = {
				GravityDir.S: GravityDir.W,
				GravityDir.W: GravityDir.N,
				GravityDir.N: GravityDir.E,
				GravityDir.E: GravityDir.S
			}
			gravity_dir = change_chart[gravity_dir]
			up_direction = up_direction.rotated(+90).round()
		SwitchDir["RIGHT"]: 
			rot_goal -= 90
			var change_chart = {
				GravityDir.S: GravityDir.E,
				GravityDir.E: GravityDir.N,
				GravityDir.N: GravityDir.W,
				GravityDir.W: GravityDir.S
			}
			gravity_dir = change_chart[gravity_dir]
			up_direction = up_direction.rotated(-90).round()

func set_gravity(dir: GravityDir):
	switching = true
	can_switch = false
	match dir:
		GravityDir.S:
			rot_goal = 0
			up_direction = Vector2.UP
		GravityDir.E:
			rot_goal = 90 if switch_dir == SwitchDir.LEFT else -90
			up_direction = Vector2.LEFT
		GravityDir.N:
			rot_goal = 180 if switch_dir == SwitchDir.LEFT else -180
			up_direction = Vector2.DOWN
		GravityDir.W:
			rot_goal = 270 if switch_dir == SwitchDir.LEFT else -270
			up_direction = Vector2.RIGHT
	gravity_dir = dir

func apply_gravity():
	match gravity_dir:
		GravityDir.S: velocity.y += GRAVITY
		GravityDir.E: velocity.x += GRAVITY
		GravityDir.N: velocity.y -= GRAVITY
		GravityDir.W: velocity.x -= GRAVITY

func jump():
	jumping = true
	jump_frame = 0
	apply_jump()

func apply_jump():
	match gravity_dir:
		GravityDir.S: velocity.y = -JUMP_SPEED
		GravityDir.E: velocity.x = -JUMP_SPEED
		GravityDir.N: velocity.y = JUMP_SPEED
		GravityDir.W: velocity.x = JUMP_SPEED

func move():
	walking = Input.get_axis("ui_left", "ui_right")
	match gravity_dir:
		GravityDir.S: velocity.x = Input.get_axis("ui_left", "ui_right") * SPEED
		GravityDir.E: velocity.y = Input.get_axis("ui_right", "ui_left") * SPEED
		GravityDir.N: velocity.x = Input.get_axis("ui_right", "ui_left") * SPEED
		GravityDir.W: velocity.y = Input.get_axis("ui_left", "ui_right") * SPEED

func is_falling():
	match gravity_dir:
		GravityDir.S: return velocity.y > 0
		GravityDir.E: return velocity.x > 0
		GravityDir.N: return velocity.y < 0
		GravityDir.W: return velocity.x < 0


func _on_coyotee_timer_timeout() -> void:
	coyotee_time = false
	
func kill():
	dying = true
	Global.tp(Global.last_check_point, get_tree().current_scene.scene_file_path)
