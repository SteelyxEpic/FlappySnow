extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func play_sound(path:String):
	var audio := AudioStreamPlayer.new()
	audio.stream = load("res://" + path)
	audio.bus = "SFX"
	audio.finished.connect(audio.queue_free)
	add_child(audio)
	audio.play()
	return audio
