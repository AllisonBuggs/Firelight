extends Control

@export var music : AudioStream

@onready var SFXStream = $UIstreamSFX
@onready var eyeAnimationPlayer = $AnimationPlayer

var next_screen : String

var current_screen : Control

const SETTINGS = preload("uid://gaxsfxeq5rc5")
const SAVE_LOAD_MENU = preload("uid://d0m7qdpcqhgjg")
const START = preload("uid://smfy6o6ksri")
const MAIN_MENU = preload("uid://b7qulpru2omp1")

func _ready() -> void:
	Userinterface.allow_open = false
	current_screen = $MainMenu
	GlobalMusicPlayer.changeMusic(music)

func change_screen()-> void:
	start_trans_animations()
	await eyeAnimationPlayer.animation_finished
	match next_screen:
		"start_game":
			current_screen.queue_free()
			get_tree().change_scene_to_file("res://resources/scenes/maps/Intro.tscn")
		"start_new":
			current_screen.queue_free()
			var scene = START.instantiate()
			add_child(scene)
			current_screen = scene
		"settings":
			current_screen.queue_free()
			var scene = SETTINGS.instantiate()
			add_child(scene)
			current_screen = scene
		"save_management":
			current_screen.queue_free()
			var scene = SAVE_LOAD_MENU.instantiate()
			add_child(scene)
			current_screen = scene
		"main":
			if current_screen:
				current_screen.queue_free()
			var scene = MAIN_MENU.instantiate()
			add_child(scene)
			current_screen = scene
		"desktop":
			get_tree().quit(0)
	current_screen.manager = self

func start_trans_animations() -> void:
	eyeAnimationPlayer.play("transitionIn")
	eyeAnimationPlayer.queue("transitionOut")
	SFXStream.pitch_scale = randf_range(1,1.5)
	SFXStream.play()
