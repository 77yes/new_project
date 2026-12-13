extends CharacterBody3D


const SPEED = 500
const JUMP_VELOCITY = 4.5
const SPEED_ROTATE = 15

@onready var start_pos = position
@export var path_length = 16

@onready var start_angle = rotation.y
var is_rotate = false
var current_angle = 0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := (transform.basis * Vector3.FORWARD).normalized()
	if start_pos.distance_to(position) >= path_length / 2:
		direction = Vector3.ZERO
		is_rotate = true
		
	var rotation_center_offset = Vector3(0.5, 0, 0)
	if is_rotate == true:
		var angle = SPEED_ROTATE * delta
	
		# Розраховуємо позицію до повороту
		var pos_before = global_position
		rotate_y(angle)
		current_angle += angle
		if current_angle >= PI:
			is_rotate = false
			current_angle = 0
		
			# 1. Жорстке вирівнювання кута (це у вас вже є)
			rotation.y = wrapf(start_angle + PI, -PI, PI)
			start_angle = rotation.y

			# 2. Оновлюємо start_pos, інакше він буде порівнювати відстань 
			# від старої точки, що призведе до хаотичних розворотів
			start_pos = position
			direction = (transform.basis * Vector3.FORWARD).normalized()
	#if is_rotate == true:
		#var angle = SPEED_ROTATE * delta
		#rotate_y(angle)
		#current_angle += angle
		#
		#if current_angle >= PI:
			#is_rotate = false
			#current_angle = 0
			## Вирівнювання персонажа щоб позбавитись похибки
			#rotation.y = start_angle + PI
			#start_angle = rotation.y
			## Робимо крок, щоб в новому напряку, щоб вийты за межі д
			#direction = (transform.basis * Vector3.FORWARD).normalized()
		
	if direction:
		velocity.x = -direction.x * SPEED * delta
		velocity.z = -direction.z * SPEED * delta
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
	
		# Перевіряємо, чи це гравець
		if collider.name == "hero":
			# Зупиняємо гру
			get_tree().paused = true
	  
			# Шукаємо UI інтерфейс (він має бути десь на сцені)
			var ui = get_tree().root.find_child("GameOverUI", true, false)
			if ui:
				ui.visible = true
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
	move_and_slide()
