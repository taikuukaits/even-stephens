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
	add_level_4()
	add_level_5()
	add_level_6()
	return
	add_level_7()
	add_level_8()
	add_level_9()
	add_level_10()
	
func apple(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Apple")
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/apple.png"
	food.physics_texture_path = food.icon_texture_path
	
func apple_slice(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Apple Slice")
	food.displayable_rule_text = "Must be with another apple slice."
	food.icon_texture_path = "res://assets/kenney_food/apple-half.png"
	food.physics_texture_path = food.icon_texture_path
	
func pineapple(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Pineapple")
	food.displayable_rule_text = "Total foods must be above 2."
	food.icon_texture_path = "res://assets/kenney_food/pineapple.png"
	food.physics_texture_path = food.icon_texture_path
	
func bread(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Bread")
	food.displayable_rule_text = "Must be with an Oily food."
	food.icon_texture_path = "res://assets/kenney_food/bread.png"
	food.physics_texture_path = food.icon_texture_path

func red_wine(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Red Wine")\
		.set_tags(["Wine", "Drink"])
	food.displayable_rule_text = "Cannot be with another wine."
	food.icon_texture_path = "res://assets/kenney_food/wine-red.png"
	food.physics_texture_path = food.icon_texture_path
	
func white_wine(level: Registry.Level):
	var food = level.add_food()\
		.set_name("White Wine")\
		.set_tags(["Wine", "Drink"])
	food.displayable_rule_text = "Must be with something Cheesy."
	food.icon_texture_path = "res://assets/kenney_food/wine-white.png"
	food.physics_texture_path = food.icon_texture_path
	
func cheese(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Cheese")\
		.set_tags(["Cheesy"])
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/cheese.png"
	food.physics_texture_path = food.icon_texture_path
	
func pizza(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Pizza")\
		.set_tags(["Cheesy", "Oily"])
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/pizza.png"
	food.physics_texture_path = food.icon_texture_path
	
func soup(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Soup")\
		.set_tags(["Oily"])
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/bowl-broth.png"
	food.physics_texture_path = food.icon_texture_path
	
func pudding(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Pudding")
	food.displayable_rule_text = "Can't be with with a Wine."
	food.icon_texture_path = "res://assets/kenney_food/pudding.png"
	food.physics_texture_path = food.icon_texture_path
	
func donut(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Donut")
	food.displayable_rule_text = "Must be with a Drink."
	food.icon_texture_path = "res://assets/kenney_food/donut-chocolate.png"
	food.physics_texture_path = food.icon_texture_path
	
func frappe(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Frappe")\
		.set_tags(["Drink"])
	food.displayable_rule_text = ""
	food.icon_texture_path = "res://assets/kenney_food/frappe.png"
	food.physics_texture_path = food.icon_texture_path
	
func ice_cream(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Ice Cream")
	food.displayable_rule_text = "Cannot be with Wine."
	food.icon_texture_path = "res://assets/kenney_food/ice-cream.png"
	food.physics_texture_path = food.icon_texture_path
	
func cake(level: Registry.Level):
	var food = level.add_food()\
		.set_name("Cake")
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
	
	red_wine(level)
	white_wine(level)
	cheese(level)
	apple_slice(level)
	apple_slice(level)
	
	level.add_eater()\
		.set_name("Larry")
	
	level.add_eater()\
		.set_name("Benny")
		
	level.add_eater()\
		.set_name("Marv")

func add_level_5():
	var level: Registry.Level = registry.add_level("5")
	
	frappe(level)
	donut(level)
	white_wine(level)
	pizza(level)
	
	level.add_eater()\
		.set_name("Wally")
	
	level.add_eater()\
		.set_name("Winston")

func add_level_6():
	var level: Registry.Level = registry.add_level("6")
	
	white_wine(level)
	white_wine(level)
	cheese(level)
	frappe(level)
	donut(level)
	pizza(level)
	bread(level)
	
	level.add_eater()\
		.set_name("Ollie")
	
	level.add_eater()\
		.set_name("Rex")
		
	level.add_eater()\
		.set_name("Dino")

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
