extends Node
class_name Evaluator

func evaluate_food_set(eater_state: PuzzleController.EaterState, foods: Array[PuzzleController.FoodState]):
	# idk best way to do this, just one rule at a time
	# "Apple Slice": "Must be with another apple slice."
	for food:PuzzleController.FoodState in foods: 
		if food.food.name == "Apple Slice": # "Must be with another apple slice."
			check_happy(food, count_named(foods, "Apple Slice") >= 2, "Not with another Apple Slice")
		elif food.food.name == "Pineapple": # "Total foods must be above 2."
			check_happy(food, foods.size() > 2, "Total foods only " + str(foods.size()))
		elif food.food.name == "Red Wine" or food.food.name == "White Wine":
			check_happy(food, count_tagged(foods, "Wine") == 1, "Not with another Wine")
			if food.food.name == "White Wine": # "Must be with something Cheesy."
				also_check_happy(food, count_tagged(foods, "Cheesy") >= 0, "Not with something Cheesy.")
		elif food.food.name == "Pudding":
			check_happy(food, count_tagged(foods, "Wine") == 0, "Not with a Wine")
		elif food.food.name == "Bread":
			check_happy(food, count_tagged(foods, "Oily") >= 1, "Not with something Oily")
		else:
			food.synced_happy = true
			food.synced_happy_reason = ""

func also_check_happy(food, condition, reason):
	if not condition and food.synced_happy:
		sad(food, reason)

func check_happy(food, condition, reason):
	if condition:
		happy(food)
	else:
		sad(food, reason)

func happy(food):
	food.synced_happy = true
		
func sad(food, reason):
	food.synced_happy = false
	food.synced_happy_reason = reason
	
func with_named(foods, named):
	return count_named(foods, named) >= 1

func count_named(foods, named):
	var cnt = 0
	for food:PuzzleController.FoodState in foods:
		if food.food.name == named:
			cnt += 1
	return cnt
	
func count_tagged(foods, tag_name):
	var cnt = 0
	for food:PuzzleController.FoodState in foods:
		var has_tag = false
		for tag in food.food.tags:
			if tag == tag_name:
				cnt += 1
		
		if has_tag:
			cnt += 1
	return cnt
	
func evaluate(food_states, eater_states):
	# lets just clear the eaters state
	for eater_state: PuzzleController.EaterState in eater_states:
		eater_state.synced_happy = false
	for food_state: PuzzleController.FoodState in food_states:
		food_state.synced_happy = true
	
	# basically process each eater once at a time
	for eater_state: PuzzleController.EaterState in eater_states:
		var foods: Array[PuzzleController.FoodState]
		for food in eater_state.synced_associated_foods:
			for food_state in food_states:
				if food_state.food == food:
					foods.append(food_state)
					
		evaluate_food_set(eater_state, foods)
