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
	
	
@onready var value_label: RichTextLabel = %ValueLabel
@onready var rule_text_label: RichTextLabel = %RuleText
@onready var icon_rect: TextureRect = %IconRect
@onready var title_label: RichTextLabel = %TitleLabel


func set_icon_texture(texture):
	icon_rect.texture = texture

func set_rule_text(text):
	rule_text_label.text = text

func set_title_text(text):
	title_label.text = text

	
var current_value:int = 0
func update_current_value(current_value_, color = "white"): 
	current_value = current_value_
	value_label.text = "[color=" + color + "]" + str(current_value)
