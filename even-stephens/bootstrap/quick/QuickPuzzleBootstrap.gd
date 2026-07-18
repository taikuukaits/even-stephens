extends Node

@export var level_id: String = "1"

func _ready() -> void:
	var bs = CommonBootstrap.new()
	bs.initialize()
	
	# not initialize our stuff
	var puzzle_controller = PuzzleController.create(self)
	
	var levels = bs.registry.levels
	for level in levels: 
		if level.id == level_id:
			puzzle_controller.start_level(level)
			return
	
	push_error("Nothing to do!")
