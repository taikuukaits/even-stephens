extends Node
class_name FoodRuleRender


static func create(parent: Node) -> FoodRuleRender: 
	var wrapper = parent.get_tree().get_first_node_in_group("RuleOverlay")
	if not wrapper:
		wrapper = CanvasLayer.new()
		parent.get_tree().root.add_child(wrapper)
		wrapper.add_to_group("RuleOverlay")
	
	var it = load("res://core/food/food_rule_render.tscn").instantiate()
	wrapper.add_child(it)
	return it
