extends Control

@export var manager : Control

@onready var extras_b: Button = $VBoxContainer/VBoxContainer2/ExtrasSelection
@onready var diff_b: Button = $VBoxContainer/VBoxContainer/DifficultySelection
@onready var start_b: Button = $VBoxContainer/StartButton

var extraSelection : int = 0
var difficultySelection : int = 0

func _on_difficulty_selection_pressed() -> void:
	difficultySelection += 1
	match difficultySelection:
		1:diff_b.text = "Easy"
		2:diff_b.text = "Normal"
		3:diff_b.text = "Hard"
		4:diff_b.text = "Hard ++"
		5:
			difficultySelection = 1
			diff_b.text = "Easy"

func extras_pressed() -> void:
	extraSelection += 1
	match extraSelection:
		0:extras_b.text = "None"
		1:extras_b.text = "Devloper Commentary"
		2:
			extraSelection = 0
			extras_b.text = "None"

func start_game() -> void:
	manager.next_screen = "start_game"
	manager.change_screen()
