extends Node
class_name PuzzleController

var dragging_physical: FoodPhysicsRender
var dragging_render: FoodDragRender
var hovering: Array[FoodPhysicsRender] = []
var all_food: Array[FoodPhysicsRender] = []

func started_hovering(it):
	hovering.append(it)

func stopped_hovering(it):
	hovering.erase(it)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		if hovering.size() == 1:
			dragging_physical = hovering[0]
			dragging_physical.freeze = true
			dragging_physical.visible = false
			dragging_render = dragging_physical.create_drag_render()
	if Input.is_action_just_released("click"):
		if dragging_render and dragging_physical:
			dragging_render.queue_free()
			dragging_physical.global_position = dragging_render.global_position
			dragging_physical.freeze = false
			dragging_physical.visible = true
			dragging_physical = null
			dragging_render = null
		
	if dragging_render:
		dragging_render.global_position = dragging_render.get_global_mouse_position()
	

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
		render.initialize(food, self)
		render.position.x = left_pad + (level.foods.find(food) * food_width)
		render.position.y = -50
		render.apply_impulse(Vector2(20,20) * randf(), Vector2(20, 20) * randf())
		all_food.append(render)


	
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
