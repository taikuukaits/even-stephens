extends Node
class_name EaterRender

static func create(parent: Node) -> EaterRender: 
	var it = load("res://core/eater/eater_render.tscn").instantiate()
	parent.add_child(it)
	return it

var eater: Registry.Eater
var current_value: int
@onready
var value_label: RichTextLabel = %ValueLabel
@onready
var name_label: RichTextLabel = %NameLabel

func initialize(eater_: Registry.Eater):
	eater = eater_
	name_label.text = eater.name
	value_label.text = str(current_value)
