extends CharacterBody2D

@onready var sprite_head = $sprite/Triangle1Head
@onready var animation = $animation

const GravityDir = Global.Cardinal
const Direction = Global.Direction

@export var gravity_dir: Global.Cardinal
@export var direction: Global.Direction

const SPEED: int = 150
const GRAVITY = 50

var walking = true

func _ready() -> void:
	sprite_head.flip_h = direction == Direction.LEFT
	animation.current_animation = "default"
	match gravity_dir:
		GravityDir.S: rotation_degrees = 0 
		GravityDir.E: rotation_degrees = -90 
		GravityDir.N: rotation_degrees = 180
		GravityDir.W: rotation_degrees = -270

func switch_direction():
	direction = Direction.LEFT if direction == Direction.RIGHT else Direction.RIGHT
	sprite_head.flip_h = direction == Direction.LEFT

func walk():
	match gravity_dir:
		GravityDir.S: velocity.x = -SPEED if direction == Direction.LEFT else SPEED
		GravityDir.E: velocity.y = -SPEED if direction == Direction.RIGHT else SPEED
		GravityDir.N: velocity.x = -SPEED if direction == Direction.RIGHT else SPEED
		GravityDir.W: velocity.y = -SPEED if direction == Direction.LEFT else SPEED

func apply_gravity():
	match gravity_dir:
		GravityDir.S: velocity.y += GRAVITY
		GravityDir.E: velocity.x += GRAVITY
		GravityDir.N: velocity.y -= GRAVITY
		GravityDir.W: velocity.x -= GRAVITY

func _process(_delta: float) -> void:
	if walking:
		walk()
		apply_gravity()
		move_and_slide()


func _on_flip_area_left_body_exited(body: Node2D) -> void:
	if body is TileMapLayer and direction == Direction.LEFT:
		switch_direction()


func _on_flip_area_right_body_exited(body: Node2D) -> void:
	if body is TileMapLayer and direction == Direction.RIGHT:
		switch_direction()


func _on_flip_area__wall_left_body_entered(body: Node2D) -> void:
	if body is TileMapLayer and direction == Direction.LEFT:
		switch_direction()


func _on_flip_area__wall_right_body_entered(body: Node2D) -> void:
	if body is TileMapLayer and direction == Direction.RIGHT:
		switch_direction()


func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group('player_hitbox'):
		area.get_parent().jump()
		queue_free()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body is Player:
		body.kill()
