extends Node2D
class_name FoodDragRender

static func create(tree: SceneTree) -> FoodDragRender: 
	var wrapper = tree.get_first_node_in_group("DragOverlay")
	if not wrapper:
		wrapper = CanvasLayer.new()
		tree.root.add_child(wrapper)
		wrapper.add_to_group("DragOverlay")
	
	var it = load("res://core/food/food_drag_render.tscn").instantiate()
	wrapper.add_child(it)
	return it
	
@onready
var sprite: Sprite2D = %Sprite

var food: Registry.Food
var controller: PuzzleController
func initialize(food_: Registry.Food, controller_: PuzzleController):
	food = food_
	controller = controller_
	sprite.texture = food.get_physics_texture()
