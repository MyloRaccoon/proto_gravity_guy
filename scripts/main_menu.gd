extends Control

@onready var main = $main_menu
@onready var name_entry_menu = $name_entry_menu

@onready var name_entry = $name_entry_menu/te_name

func _on_btn_quit_pressed() -> void:
	get_tree().quit()


func _on_btn_new_pressed() -> void:
	Global.tp(Vector2(683.0, 431.0), "res://scenes/intro.tscn")
	main.hide()
	name_entry_menu.show()


func start():
	Global.tp(Vector2(683.0, 431.0), "res://scenes/intro.tscn")



func _on_btn_back_pressed() -> void:
	main.show()
	name_entry_menu.hide()
