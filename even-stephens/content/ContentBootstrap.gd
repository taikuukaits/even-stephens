extends Node
class_name ContentBootstrap

var bootstrap: CommonBootstrap
var registry: Registry

func initialize(bootstrap_: CommonBootstrap):
	bootstrap = bootstrap_
	registry = bootstrap.registry
	add_level_1()
	add_level_2()
	add_level_3()
	return
	add_level_4()
	add_level_5()
	add_level_6()
	add_level_7()
	add_level_8()
	add_level_9()
	add_level_10()
	
func apple(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Apple")\
		.set_base_value(4)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/apple.png"
	food.physics_texture_path = food.icon_texture_path
	
func apple_slice(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Apple Slice")\
		.set_base_value(2)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/apple-half.png"
	food.physics_texture_path = food.icon_texture_path
	
func pineapple(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Pineapple")\
		.set_base_value(0)\
		.add_rule()\
			.set_text("+1 per other food")\
			#.evaluator()\
			#.set_script("res://content/foods/Apple.gd")
			.build()
	food.displayable_rule_text = "+2 per other food"
	food.icon_texture_path = "res://assets/kenney_food/pineapple.png"
	food.physics_texture_path = food.icon_texture_path

func red_wine(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Red Wine")\
		.set_base_value(2)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/wine-red.png"
	food.physics_texture_path = food.icon_texture_path
	
func white_wine(level: Registry.Level):
	var food = level.add_food()\
		.set_name("White Wine")\
		.set_base_value(2)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/wine-white.png"
	food.physics_texture_path = food.icon_texture_path
	
func cheese(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Cheese")\
		.set_base_value(2)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/cheese.png"
	food.physics_texture_path = food.icon_texture_path
	
func cake(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Cake")\
		.set_base_value(12)
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/cake.png"
	food.physics_texture_path = food.icon_texture_path
	
func add_level_1():
	var level: Registry.Level = registry.add_level("1")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Stephen")
	
	level.add_eater()\
		.set_name("Greg")

func add_level_2():
	var level: Registry.Level = registry.add_level("2")

	cake(level)
	apple_slice(level)
	apple_slice(level)
	apple_slice(level)
	pineapple(level)
	
	level.add_eater()\
		.set_name("Thomas")
	
	level.add_eater()\
		.set_name("Percy")

func add_level_3():
	var level: Registry.Level = registry.add_level("3")
	
	red_wine(level)
	red_wine(level)
	white_wine(level)
	cheese(level)
	
	level.add_eater()\
		.set_name("Bert")
	
	level.add_eater()\
		.set_name("Carl")
		
	level.add_eater()\
		.set_name("Terry")

func add_level_4():
	var level: Registry.Level = registry.add_level("4")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_5():
	var level: Registry.Level = registry.add_level("5")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_6():
	var level: Registry.Level = registry.add_level("6")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_7():
	var level: Registry.Level = registry.add_level("7")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_8():
	var level: Registry.Level = registry.add_level("8")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_9():
	var level: Registry.Level = registry.add_level("9")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")

func add_level_10():
	var level: Registry.Level = registry.add_level("10")
	
	apple_slice(level)
	apple_slice(level)
	apple(level)
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")
