extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4
const MOUSE_SENS := 0.002

var rot_y = 0.0
var gravity = 9.81

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)



func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rot_y -= event.relative.x * MOUSE_SENS
		rotation.y = rot_y

	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("ui_down", "ui_up", "ui_left", "ui_right")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = 0
		velocity.z = 0
		
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		# Перевіряємо, чи це гравець
		if collider.name == "FINISH":
			# Зупиняємо гру
			get_tree().paused = true
			
			# Шукаємо UI інтерфейс (він має бути десь на сцені)
			var ui = get_tree().root.find_child("YouWinUI", true, false)
			if ui:
				ui.visible = true # Показуємо екран
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	move_and_slide()
