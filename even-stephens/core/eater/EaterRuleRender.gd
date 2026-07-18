extends Node
class_name EaterRuleRender

@onready var rule_label = %RuleLabel

static func create(parent: Node) -> EaterRuleRender: 
	var it = load("res://core/eater/eater_rule_render.tscn").instantiate()
	parent.add_child(it)
	return it


func _ready() -> void:
	pass


func initialize():
	pass
