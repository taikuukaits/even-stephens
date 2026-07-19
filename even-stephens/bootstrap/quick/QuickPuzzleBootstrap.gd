extends Node

@export var level_id: String = "1"

var puzzle_controller:PuzzleController
var current_level
var bs
@onready
var victory = $Victory

func _ready() -> void:
	bs = CommonBootstrap.new()
	bs.initialize()
	
	# not initialize our stuff
	puzzle_controller = PuzzleController.create(self)
	
	var levels = bs.registry.levels
	for level in levels: 
		if level.id == level_id:
			current_level = level
			puzzle_controller.start_level(level)
			break
	
	
	puzzle_controller.ready_for_next_level.connect(ready_for_next_level)

func ready_for_next_level():
	var cur = bs.registry.levels.find(current_level)
	var next = cur + 1
	if next >= bs.registry.levels.size():
		victory.scale = Vector2.ZERO
		victory.visible = true
		victory.move_to_front()
		create_tween().tween_property(victory, "scale", Vector2.ONE, 2.0)
		
	else:
		current_level = bs.registry.levels[next]
		puzzle_controller.start_level(current_level)
