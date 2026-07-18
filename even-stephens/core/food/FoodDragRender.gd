extends RigidBody2D
class_name FoodDragRender

static func create(parent: Node) -> FoodDragRender: 
	var it = load("res://core/food/food_drag_render.tscn").instantiate()
	parent.add_child(it)
	return it

func initialize(food: Registry.Food):
	pass
