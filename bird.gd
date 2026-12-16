extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -300.0
const BIRD_0000 = preload("uid://bow3gsbqjkcnr")
var multi = 1
var lives = 3
var invul = false
var gravitystrength = 1
var jumpstrength = 1


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and not $"../ready".visible:
		velocity += get_gravity() * delta * gravitystrength

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and lives > 0:
		Global.play_sound("fly.mp3")
		if velocity.y < 0:
			multi += 0.2
		else:
			multi = 1
		velocity.y = JUMP_VELOCITY * multi * jumpstrength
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
		$"../effect".color = Color(1.0, 1.0, 1.0, 1.0)
		$"../effect".show()
		var tween = create_tween()
		tween.tween_property($"../effect", "modulate:a", 0, 0.3)
		tween.tween_callback(func():
			$"../effect".modulate.a = 1
			$"../effect".hide())
		Global.play_sound("doodeon.mp3")
		$"..".points += 1
		print("crossed")
	elif not invul:
		$"../effect".color = Color(1.0, 0.0, 0.0, 1.0)
		$"../effect".show()
		var tween = create_tween()
		tween.tween_property($"../effect", "modulate:a", 0, 0.3)
		tween.tween_callback(func():
			$"../effect".modulate.a = 1
			$"../effect".hide())
		Global.play_sound("hurt.mp3")
		print("hit")
		lives -= 1
		$"../live".text = "lives remaining: " + str(lives)
		invul = true
		tween = create_tween()
		tween.set_loops(5)
		tween.tween_property(self, "modulate:a", 0.5, 0.2)
		tween.tween_property(self, "modulate:a", 1.0, 0.2)
		tween.tween_callback(func():
			invul = false)
		if lives == 0:
			$"../try".show()
		
