extends CanvasLayer
class_name Transition

signal transition_finished

@onready var rect = $ColorRect

const SPEED = 20

enum States {IN, OUT, WAITING}
var state = States.WAITING

func trans_out():
	rect.position = Vector2(0, -rect.size.y)
	state = States.OUT

func trans_in():
	rect.position = Vector2.ZERO
	state = States.IN

func _process(_delta: float) -> void:
	match state:
		States.OUT: 
			rect.position.y += SPEED
			if rect.position.y >= 0:
				state = States.WAITING
				rect.position.y = 0
				transition_finished.emit()
		States.IN: 
			rect.position.y += SPEED
			if rect.position.y >= rect.size.y:
				state = States.WAITING
				rect.position.y = -rect.size.y
				transition_finished.emit()
