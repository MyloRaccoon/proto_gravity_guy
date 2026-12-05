extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.timer_runnig = false
	text  = "(btw you took " + str(Global.timer) + " seconds)"
