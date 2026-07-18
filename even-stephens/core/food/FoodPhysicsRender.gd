extends RigidBody2D
class_name FoodPhysicsRender

@onready
var mouse_area: Area2D = %MouseArea

static func create(parent: Node) -> FoodPhysicsRender: 
	var it = load("res://core/food/food_physics_render.tscn").instantiate()
	parent.add_child(it)
	return it

var food: Registry.Food
func initialize(food_: Registry.Food):
	food = food_


func _ready() -> void:
	mouse_area.mouse_entered.connect(on_mouse_entered)
	mouse_area.mouse_exited.connect(on_mouse_exited)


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
	
func on_mouse_exited():
	hide_rules()
	
