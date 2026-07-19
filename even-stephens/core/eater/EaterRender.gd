extends Node
class_name EaterRender

static func create(parent: Node) -> EaterRender: 
	var it = load("res://core/eater/eater_render.tscn").instantiate()
	parent.add_child(it)
	return it

var controller: PuzzleController
var eater: Registry.Eater
var current_value: int
@onready
var value_label: RichTextLabel = %ValueLabel
@onready
var name_label: RichTextLabel = %NameLabel
@onready
var feeding_area: Area2D = %FeedingArea
@onready
var face: Sprite2D = %Face
@onready
var rule_label: RichTextLabel = %RuleText
@onready
var rule_container: Control = %RuleContainer
@onready
var mouse_area: Area2D = %MouseArea

func show_happy():
	face.texture = load("res://assets/kenney_faces/face_a.png")

func show_sad():
	face.texture = load("res://assets/kenney_faces/face_b.png")


func initialize(eater_: Registry.Eater, controller_: PuzzleController):
	eater = eater_
	controller = controller_
	name_label.text = eater.name
	value_label.text = str(current_value)

func _ready() -> void:
	feeding_area.area_entered.connect(on_body_entered)
	feeding_area.area_exited.connect(on_body_exited)
	
	mouse_area.mouse_entered.connect(on_mouse_entered)
	mouse_area.mouse_exited.connect(on_mouse_exited)
	
	rule_container.visible = false
	

func get_global_feed_position():
	return face.to_global(face.get_rect().get_center()) + Vector2(0, 35)

func update_current_value(current_value_): 
	current_value = current_value_
	value_label.text = str(current_value)

func on_mouse_entered():
	rule_container.visible = true
	
func on_mouse_exited():
	rule_container.visible = false

func on_body_entered(it): 
	var parent = it.get_parent()
	if parent is FoodPhysicsRender:
		controller.assign_food(parent, self)
	
func on_body_exited(it): 
	var parent = it.get_parent()
	if parent is FoodPhysicsRender:
		controller.unassign_food(parent, self)
		
func set_hover_text(text, color):
	if color:
		rule_label.text = "[color=" + color + "]" + text
	else:
		rule_label.text = text
	
	
