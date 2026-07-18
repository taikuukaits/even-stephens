extends RigidBody2D
class_name FoodPhysicsRender

@onready
var mouse_area: Area2D = %MouseArea

var controller: PuzzleController

static func create(parent: Node) -> FoodPhysicsRender: 
	var it = load("res://core/food/food_physics_render.tscn").instantiate()
	parent.add_child(it)
	return it

var food: Registry.Food
func initialize(food_: Registry.Food, controller_: PuzzleController):
	food = food_
	controller = controller_


func create_drag_render():
	var drag_render = FoodDragRender.create(get_tree())
	drag_render.initialize(food, controller)
	drag_render.rotation = rotation
	drag_render.global_position = global_position
	return drag_render
	

func _ready() -> void:
	mouse_area.mouse_entered.connect(on_mouse_entered)
	mouse_area.mouse_exited.connect(on_mouse_exited)
	
	body_entered.connect(on_body_entered)

func on_body_entered(): 
	print("jhello")
	
var rule_render: FoodRuleRender
func show_rules():
	if not rule_render: 
		rule_render = FoodRuleRender.create(self)
	else:
		rule_render.visible = true
	rule_render.global_position = global_position + Vector2(35, -20)
	
func hide_rules():
	if rule_render:
		rule_render.visible = false

func on_mouse_entered():
	show_rules()
	controller.started_hovering(self)
	
func on_mouse_exited():
	hide_rules()
	controller.stopped_hovering(self)
	
