extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -300.0
const BIRD_0000 = preload("uid://bow3gsbqjkcnr")
var multi = 1
var lives = 3
var invul = false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and lives > 0:
		Global.play_sound("fly.mp3")
		if velocity.y < 0:
			multi += 0.2
		else:
			multi = 1
		velocity.y = JUMP_VELOCITY * multi
	if velocity.y < 0:
		$Bird/AnimationPlayer.play("fly")
	else:
		$Bird/AnimationPlayer.play("idle")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	rotation_degrees = velocity.y/50

	move_and_slide()
	


func collided(area: Area2D) -> void:
	if area.name == "crossed":
		Global.play_sound("doodeon.mp3")
		$"..".points += 1
		print("crossed")
	elif not invul:
		print("hit")
		lives -= 1
		invul = true
		var tween = create_tween()
		tween.set_loops(5)
		tween.tween_property(self, "modulate:a", 0.5, 0.2)
		tween.tween_property(self, "modulate:a", 1.0, 0.2)
		tween.tween_callback(func():
			invul = false)
