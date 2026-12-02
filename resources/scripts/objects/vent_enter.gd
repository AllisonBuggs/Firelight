extends Area2D

const VENT_TEST = preload("uid://dciuj30cquxe")

func action() -> void:
	print("idk")
	TransitionScene.play_transition(false)
	await TransitionScene.transition_player.animation_finished
	TransitionScene.play_transition(true)
	get_tree().change_scene_to_packed(VENT_TEST)
