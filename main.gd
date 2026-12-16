extends Node2D

var mult = 1
@export var timebetween: float
const PIPES = preload("uid://dal8p0ifuvmmr")
var points = 0:
	set(new_value):
		if new_value % 5 == 0:
			Global.play_sound("ding.mp3")
			if mult > 0.5:
				mult -= 0.05
			$Timer.wait_time = timebetween * mult
		$points.text = str(new_value)
		points = new_value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = timebetween * mult
	$Timer.timeout.connect(summon)

func summon():
	var instance = PIPES.instantiate()
	instance.speed *= mult
	add_child(instance)
