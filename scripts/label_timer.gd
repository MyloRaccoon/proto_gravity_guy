extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var time = Global.timer
	text  = "(btw you took " + str(time) + " seconds)"
