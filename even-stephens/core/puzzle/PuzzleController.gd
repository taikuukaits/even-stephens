extends Node
class_name PuzzleController

static func create(parent: Node) -> PuzzleController: 
	var it = load("res://core/puzzle/puzzle_controller.tscn").instantiate()
	parent.add_child(it)
	return it
	
func start_level(level: Registry.Level):
	load_eaters(level)
	load_foods(level)
	
func load_foods(level: Registry.Level):
	var food_container: Control = get_node("%FoodContainer")
	var food_width = 50
	var container_width = food_container.size.x
	var food_size = level.foods.size() * food_width
	var remaining = container_width - food_size
	var left_pad = remaining / 2.0
	
	
	for food: Registry.Food in level.foods:	
		var render := FoodPhysicsRender.create(food_container)
		render.initialize(food)
		render.position.x = left_pad + (level.foods.find(food) * food_width)
		render.position.y = -50
		render.apply_impulse(Vector2(20,20) * randf(), Vector2(20, 20) * randf())


	
func load_eaters(level: Registry.Level):
	var eater_cnt = level.eaters.size()
	var eater_width = 270
	var screen_width = 1152
	var eater_size = eater_cnt * eater_width
	var remaining = screen_width - eater_size
	var left_pad = remaining / 2.0
	
	for eater: Registry.Eater in level.eaters:
		var render := EaterRender.create(self)
		render.initialize(eater)
		render.position.x = left_pad + (level.eaters.find(eater) * eater_width)
