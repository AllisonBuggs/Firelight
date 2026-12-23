extends CharacterBody3D

@onready var head: Node3D = $head
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var camera: Camera3D = $head/camera
@onready var raycast: RayCast3D = $head/raycast
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const METAL = preload("uid://uhuxi7stqhs8")
const STONE = preload("uid://dfnju0x7nbsxg")

const MOVE_SPEED: float = 8.0
const MOVE_ACCELERATION: float = 7.0
const MOVE_DECELERATION: float = 10.0

const MOUSE_SENSITIVITY_X: float = 0.3
const MOUSE_SENSITIVITY_Y: float = 0.3
const MOUSE_MAX_UP: float = 90.0
const MOUSE_MAX_DOWN: float = -80.0

var mouse_sensitivity: float = 0.002
var camera_pitch: float = 0.0

var tween: Tween

var can_move: bool = true
var freelook: bool = false
var mouse_captured: bool = true

func _ready() -> void:
	if mouse_captured:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func turnHead(dir : String) -> void:
	if handleTween():
		can_move = false
		var ang: float
		if dir == "left":
			ang = rotation.y + deg_to_rad(90)
		else:
			ang = rotation.y - deg_to_rad(90)
		tween.tween_property(self, "rotation:y", ang, 0.5)
		await tween.finished
		can_move = true

func step(step_amount: float) -> void:
	if handleTween():
		# Calculate movement relative to the player's rotation
		var movement = global_basis * Vector3(0, 0, step_amount)
		var new_pos = global_position + movement

		# Convert global movement into ShapeCast local coordinates
		raycast.target_position = raycast.global_basis.inverse() * movement
		
		raycast.force_raycast_update()

		var blocked = false

		if raycast.is_colliding():
			blocked = true

		if blocked:
			print("no space")
			tween.kill()
			return

		print("moving")
		animation_player.play("walk")
		tween.tween_property(self, "global_position", new_pos, 1)

func handleTween() -> bool:
	if tween and tween.is_running():
		return false

	if tween:
		tween.kill()

	tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_IN_OUT)

	return true

func toggle_freelook() -> void:
	freelook = !freelook
	if freelook:
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
		GlobalSignalBus.emit_signal("forceMouseVisibiltyShow")
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		GlobalSignalBus.emit_signal("forceMouseVisibiltyHide")
		camera_pitch = 0
		head.rotation = Vector3(0,0,0)

func _input(event: InputEvent) -> void:
	var step_amount : float = 1.5
	
	if event.is_action_released("interact"):
		var collider = raycast.get_collider()
		if collider is Area3D:
			if collider.has_method("interact"):
					collider.interact()

	if event.is_action_released("MoveUp"):
		step(-step_amount)
	if event.is_action_released("freelook_toggle"):
		toggle_freelook()
	elif event.is_action_released("MoveLeft"):
		turnHead("left")
	elif event.is_action_released("MoveRight"):
		turnHead("right")
	elif event.is_action_released("MoveDown"):
		step(step_amount)
		
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CONFINED_HIDDEN:
			head.rotate_y(-event.relative.x * mouse_sensitivity)

			camera_pitch -= event.relative.y * mouse_sensitivity
			camera_pitch = clamp(
				camera_pitch,
				deg_to_rad(-89.0),
				deg_to_rad(89.0)
			)
			head.rotation.x = camera_pitch

func _physics_process(delta: float) -> void:
	if !can_move:
		velocity.x = 0.0
		velocity.z = 0.0
		move_and_slide()
		return

	# Get movement input
	var input_dir := Vector3.ZERO

	# Normalize input
	input_dir = input_dir.normalized()

	# Convert movement direction relative to player rotation
	var direction := global_basis * input_dir
	direction.y = 0.0
	direction = direction.normalized()

	# Calculate target velocity
	var target_velocity := direction * MOVE_SPEED

	# Smooth movement
	var acceleration := MOVE_ACCELERATION

	if input_dir == Vector3.ZERO:
		acceleration = MOVE_DECELERATION

	velocity.x = move_toward(
		velocity.x,
		target_velocity.x,
		acceleration * MOVE_SPEED * delta
	)

	velocity.z = move_toward(
		velocity.z,
		target_velocity.z,
		acceleration * MOVE_SPEED * delta
	)

	# Handle collisions
	move_and_slide()

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if !freelook:
		if raycast.is_colliding():
			var collider = raycast.get_collider()
			if collider is Area3D:
				if collider.has_method("interact"):
					GlobalSignalBus.emit_signal("forceMouseVisibiltyShow")
			else:
				GlobalSignalBus.emit_signal("forceMouseVisibiltyHide")
		else:
				GlobalSignalBus.emit_signal("forceMouseVisibiltyHide")

func play_step_sound():
	audio_stream_player.stream = METAL
	audio_stream_player.play()
