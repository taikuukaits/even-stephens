extends RigidBody2D
class_name FoodPhysicsRender

@onready
var mouse_area: Area2D = %MouseArea

@onready
var sprite: Sprite2D = %Sprite

var controller: PuzzleController

var current_value:int = 0
func update_current_value(current_value_): 
	current_value = current_value_
	#value_label.text = str(current_value)
	
static func create(parent: Node) -> FoodPhysicsRender: 
	var it = load("res://core/food/food_physics_render.tscn").instantiate()
	parent.add_child(it)
	return it

var food: Registry.Food
func initialize(food_: Registry.Food, controller_: PuzzleController):
	food = food_
	controller = controller_
	
	sprite.texture = food.get_physics_texture()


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
		
		rule_render.set_rule_text(food.displayable_rule_text)
		rule_render.set_title_text(food.name)
		rule_render.set_icon_texture(food.get_icon_texture())
		
	else:
		rule_render.visible = true
		
	var color = "white"
	if current_value != food.base_value:
		color = "yellow"
		
	rule_render.update_current_value(current_value, color)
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
	
