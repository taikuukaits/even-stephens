extends RefCounted
class_name Registry


class TextReplacement:
	var trigger_text = ""
	var replacement = ""

var text_replacements = []

func register_text_replacement(trigger_text, replacement): 
	var t = TextReplacement.new()
	t.replacement = replacement
	t.trigger_text = trigger_text
	text_replacements.append(t)

class Eater:
	var name = ""

	func set_name(name_) -> Eater:
		name = name_
		return self

class Food:
	var name = ""
	var base_value = 0
	var rules: Array[FoodRule] = []
	var displayable_rule_text: String = ""
	var raw_rule_text: String = ""
	var icon_texture_path: String = ""
	var physics_texture_path: String = ""

	var tags = []
	func set_tags(tags_) -> Food:
		tags = tags_
		return self

	func set_name(name_) -> Food:
		name = name_
		return self
		
	func set_base_value(value_)-> Food:
		base_value = value_
		return self
		
	func add_rule() -> FoodRule:
		var r = FoodRule.new()
		r.food = self
		rules.append(r)
		return r
		
	func get_icon_texture():
		return load(icon_texture_path)
		
	func get_physics_texture():
		return load(physics_texture_path)
		
class FoodRule:
	var rule_text = ""
	var food: Food

	func set_text(rule_text_) -> FoodRule:
		rule_text = rule_text_
		return self
		
		
	func build() -> Food:
		return food
		
class Level: 
	var id = ""
	
	var foods: Array[Food] = []
	var eaters: Array[Eater] = []
	
	func add_eater() -> Eater:
		var e = Eater.new()
		eaters.append(e)
		return e
		
	func add_food() -> Food:
		var f = Food.new()
		foods.append(f)
		return f
		

var levels = []
func add_level(id) -> Level: 
	var l = Level.new()
	l.id = id
	levels.append(l)
	return l
