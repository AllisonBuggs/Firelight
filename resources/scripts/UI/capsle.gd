extends TextureRect
class_name Capsule
@export var fill : float
@export var max_fill : float = 100.0

var fill_amount : float

#func _ready() -> void:
#	material = material.duplicate()

func fill_capsule(amount : int) -> int:
	var temp = fill + amount
	var final = clamp(temp, 0, 100)
	var leftover = temp - final
	fill = final
	update_visual()
	return leftover

func update_visual() -> void:
	fill_amount = clampf(fill / max_fill, 0.0, 1.0)
	set_instance_shader_parameter("progress", fill_amount)
