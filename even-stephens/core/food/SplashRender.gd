extends Node2D

@onready
var sprite = %Sprite

func _process(delta: float) -> void:
	if position.y > 1000: 
		queue_free()
