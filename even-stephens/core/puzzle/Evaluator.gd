extends Node
class_name Evaluator

func evaluate(food_states, eater_states):
	# lets just clear the eaters state
	for eater_state: PuzzleController.EaterState in eater_states:
		eater_state.current_value = 0
		
	# and now recalculate the values
	for food_state: PuzzleController.FoodState in food_states:
		food_state.current_value = food_state.food.base_value
		if food_state.food.name == "Pineapple": # +1 per other
			if not food_state.synced_eater_state:
				food_state.current_value = 0
			else:
				food_state.current_value = 2 * (food_state.synced_eater_state.synced_associated_foods.size() - 1)
				
	
	# apply food specific rules
		
		
	for eater_state: PuzzleController.EaterState in eater_states:
		eater_state.current_value = 0 # or eater base value
		eater_state.synced_happy = false
		for food in eater_state.synced_associated_foods:
			for food_state in food_states:
				if food_state.food == food:
					eater_state.current_value += food_state.current_value
