extends CollisionShape2D
class_name Map

const DARKENING_DISTANCE = 5000.0

@export var spawn_point: Vector2
@export var gravity_dir: Global.Cardinal
@export_category('Background')
@export var background: Texture2D
@export var scroll_scale: Vector2 = Vector2(0.5, 0.5)
@export var repeat_times: int = 5

@onready var parallax := Parallax2D.new()
@onready var border := Line2D.new()

func _ready():
	add_background()
	draw_limits()

func _process(_delta: float) -> void:
	var player = Global.player
	if not (player == null or player.dying):
		var p_pos = player.position
		var limit_x = shape.size.x / 2
		var limit_y = shape.size.y / 2
		
		if abs(p_pos.x) >= limit_x or abs(p_pos.y) >= limit_y:
			player.kill()
			return 
		
		var dist_to_border = min(limit_x - abs(p_pos.x), limit_y - abs(p_pos.y))
		
		var t = clamp(dist_to_border / DARKENING_DISTANCE, 0.0, 1.0)
		var brightness = lerp(0.3, 1.0, t)
		
		parallax.modulate = Color(brightness, brightness, brightness)

func add_background():
	add_child(parallax)
	parallax.z_index = -100
	parallax.scroll_scale = scroll_scale
	parallax.repeat_times = repeat_times
	parallax.repeat_size = background.get_size()
	var bg_sprite = Sprite2D.new()
	bg_sprite.texture = background
	parallax.add_child(bg_sprite)

func draw_limits():
	add_child(border)
	border.width = 5
	border.default_color = Color.RED
	border.closed = true

	var sx = shape.size.x / 2
	var sy = shape.size.y / 2
	border.points = [
		Vector2(-sx, -sy),
		Vector2(sx, -sy),
		Vector2(sx, sy),
		Vector2(-sx, sy),
	]
