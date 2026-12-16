extends Node2D

var speed = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup()
func setup():
	position = Vector2(1155, 325)
	var offsettop = randi_range(80, 170)
	var offsetbottom = randi_range(80, 170)
	get_child(0).position.y = -get_child(0).size.y - offsettop
	get_child(0).position.x = -get_child(0).size.x/2
	get_child(1).position.y = offsetbottom
	get_child(1).position.x = -get_child(1).size.x/2
	position.y = randi_range(offsettop, 650 - offsetbottom)
	var tween = create_tween()
	tween.tween_property(self, "position:x", -get_child(0).size.x/2, speed)
	tween.tween_callback(queue_free)
