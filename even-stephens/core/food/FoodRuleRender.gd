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
@onready var tag_text_label: RichTextLabel = %TagText
@onready var icon_rect: TextureRect = %IconRect
@onready var title_label: RichTextLabel = %TitleLabel


func set_icon_texture(texture):
	icon_rect.texture = texture

var rule_text = ""
var happiness = false

func set_rule_text(text):
	rule_text = text
	sync()

func set_tags(tags):
	var text = ""
	for tag in tags:
		var tag_color = "purple"
		text += "[bgcolor=" + tag_color + "] " + tag + " [/bgcolor]" + "   "
	tag_text_label.text = text

func sync():
	var color = "black"
	if not happiness:
		color = "dark_red"
	rule_text_label.text = "[color=" + color + "]" + rule_text
	
func set_title_text(text):
	title_label.text = text
	
func update_current_happiness(happiness_): 
	happiness = happiness_
	sync()
