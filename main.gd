extends Node2D

var mult = 1
@export var timebetween: float
const PIPES = preload("uid://dal8p0ifuvmmr")
var points = 0:
	set(new_value):
		if new_value % 5 == 0:
			Global.play_sound("ding.mp3")
			$ready.show()
			if randi_range(0, 1) == 0:
				$ready.text = "Snowfall!"
				$ready/desc.text = "Gravity is getting stronger!"
				$bird.gravitystrength += 0.1
			else:
				$ready.text = "Slippery!"
				$ready/desc.text = "Jumping is harder to control!"
				$bird.jumpstrength += 0.2
			var tween = create_tween()
			tween.tween_property($ready, "modulate:a", 0, 1)
			tween.tween_callback(func():
				$ready.modulate.a = 1
				$ready.hide())
			if mult > 0.5:
				mult -= 0.05
			$Timer.wait_time = timebetween * mult
		$points.text = str(new_value)
		points = new_value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$try/Button.pressed.connect(get_tree().quit)
	$try/Button2.pressed.connect(get_tree().change_scene_to_file.bind("res://main.tscn"))
	var audio = Global.play_sound("ready.mp3")
	await audio.finished
	$ready.text = "GO!"
	audio = Global.play_sound("go.mp3")
	await audio.finished
	$ready.hide()
	$Timer.wait_time = timebetween * mult
	$Timer.timeout.connect(summon)

func summon():
	var instance = PIPES.instantiate()
	instance.speed *= mult
	add_child(instance)
