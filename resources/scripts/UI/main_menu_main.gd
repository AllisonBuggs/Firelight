extends Control

@export var manager : Control
@onready var ng_but: Button = $MarginContainer2/VBoxContainer2/newGameButton

func _ready() -> void:
	ng_but.grab_focus()

func quit() -> void:
	manager.next_screen = "desktop"
	manager.change_screen()

func settings() -> void:
	manager.next_screen = "settings"
	manager.change_screen()

func saves() -> void:
	manager.next_screen = "save_management"
	manager.change_screen()

func start() -> void:
	manager.next_screen = "start_new"
	manager.change_screen()
