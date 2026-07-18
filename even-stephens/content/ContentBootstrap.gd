extends Node
class_name ContentBootstrap

var bootstrap: CommonBootstrap
var registry: Registry

func initialize(bootstrap_: CommonBootstrap):
	bootstrap = bootstrap_
	registry = bootstrap.registry
	add_level_1()

func add_level_1():
	var level: Registry.Level = registry.add_level("1")
	
	
	level.add_food()\
		.set_name("Apple")\
		.set_base_value(0)\
		.add_rule()\
			.set_text("+1 per other [[food]]")\
			#.evaluator()\
			#.set_script("res://content/foods/Apple.gd")
			.build()
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")
	
	level.add_eater()\
		.set_name("Charlie")
		
	level.add_eater()\
		.set_name("Charlie")
	
