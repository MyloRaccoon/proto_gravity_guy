extends CharacterBody2D

@onready var sprite = $Sprite2D

const SPEED = 100
const GRAVITY = 20
const JUMP_SPEED = 280
const MAX_VELOCITY = 500

enum GravityDir {S, E, N, W}

@export var gravity_dir: GravityDir

var switching = false
var can_switch = true
var rot_goal = 0

func _physics_process(delta: float) -> void:
	
	print(velocity)
	
	if can_switch:
		sprite.modulate = Color8(255, 255, 255)
	else:
		sprite.modulate = Color8(0, 255, 0)
	
	if switching:
		rotation_degrees -= 5
		if rotation_degrees <= rot_goal:
			rotation_degrees = rot_goal
			switching = false
		
	
	if not is_on_floor():
		apply_gravity()
	
	if is_on_floor() and not switching:
		can_switch = true
	
	if is_on_floor() and Input.is_action_pressed("ui_up"):
		jump()
	
	move()
	
	clamp_velocity()
	
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and can_switch:
		switch_dir()

func clamp_velocity():
	if velocity.x > MAX_VELOCITY:
		velocity.x = MAX_VELOCITY
	if velocity.x < -MAX_VELOCITY:
		velocity.x = -MAX_VELOCITY
	if velocity.y > MAX_VELOCITY:
		velocity.y = MAX_VELOCITY
	if velocity.y < -MAX_VELOCITY:
		velocity.y = -MAX_VELOCITY

func switch_dir():
	switching = true
	can_switch = false
	rot_goal -= 90
	match gravity_dir:
		GravityDir["S"]: 
			gravity_dir = GravityDir["E"]
			up_direction = Vector2.LEFT
		GravityDir["E"]: 
			gravity_dir = GravityDir["N"]
			up_direction = Vector2.DOWN
		GravityDir["N"]:
			gravity_dir = GravityDir["W"]
			up_direction = Vector2.RIGHT
		GravityDir["W"]:
			gravity_dir = GravityDir["S"]
			up_direction = Vector2.UP
	if rot_goal == -270:
		rot_goal = 90

func apply_gravity():
	match gravity_dir:
		GravityDir["S"]: velocity.y += GRAVITY
		GravityDir["E"]: velocity.x += GRAVITY
		GravityDir["N"]: velocity.y -= GRAVITY
		GravityDir["W"]: velocity.x -= GRAVITY

func jump():
	match gravity_dir:
		GravityDir["S"]: velocity.y = -JUMP_SPEED
		GravityDir["E"]: velocity.x = -JUMP_SPEED
		GravityDir["N"]: velocity.y = JUMP_SPEED
		GravityDir["W"]: velocity.x = JUMP_SPEED

func move():
	match gravity_dir:
		GravityDir["S"]: velocity.x = Input.get_axis("ui_left", "ui_right") * SPEED
		GravityDir["E"]: velocity.y = Input.get_axis("ui_right", "ui_left") * SPEED
		GravityDir["N"]: velocity.x = Input.get_axis("ui_right", "ui_left") * SPEED
		GravityDir["W"]: velocity.y = Input.get_axis("ui_left", "ui_right") * SPEED
