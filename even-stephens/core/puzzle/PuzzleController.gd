extends Node
class_name PuzzleController

var dragging_physical: FoodPhysicsRender
var dragging_render: FoodDragRender
var hovering: Array[FoodPhysicsRender] = []
var all_food: Array[FoodPhysicsRender] = []

@onready
var serve_button: Button = %ServeButton

@onready
var reset_button: Button = %ResetButton

@onready
var music_player: AudioStreamPlayer2D = %MusicPlayer

@onready
var feed_player: AudioStreamPlayer2D = %FeedPlayer
@onready
var win_player: AudioStreamPlayer2D = %WinPlayer

signal ready_for_next_level()

class FoodState: 
	var food: Registry.Food
	var render: FoodPhysicsRender
	
	#runtime
	var assigned_eater: Registry.Eater
	var synced_eater_state: EaterState
	var synced_happy = false
	var synced_happy_reason = ""
	
class EaterState: 
	var eater: Registry.Eater
	var eater_render: EaterRender
	
	# non authoritative
	var synced_associated_physical_renders: Array[FoodPhysicsRender] 
	var synced_associated_foods: Array[Registry.Food]
	var synced_associated_food_state: Array[FoodState]
	var synced_happy = false
	
	
var food_states: Array[FoodState]
var eater_states: Array[EaterState]

func assign_food(it: FoodPhysicsRender, to: EaterRender):
	for food_state: FoodState in food_states:
		if food_state.food == it.food:
			food_state.assigned_eater = to.eater
	sync_state()
	
func unassign_food(it: FoodPhysicsRender, to: EaterRender):
	for food_state: FoodState in food_states:
		if food_state.food == it.food:
			if food_state.assigned_eater == to.eater:
				food_state.assigned_eater = null
	sync_state()
	
func sync_state():
	if animating: 
		return 
	# rebuild associated
	for eater: EaterState in eater_states:
		eater.synced_associated_foods.clear()
		eater.synced_associated_physical_renders.clear()
		eater.synced_associated_food_state.clear()
		
	for food_state: FoodState in food_states:
		food_state.synced_eater_state = null
		if food_state.assigned_eater:
			for eater_state: EaterState in eater_states:
				if eater_state.eater == food_state.assigned_eater:
					food_state.synced_eater_state = eater_state
					eater_state.synced_associated_foods.append(food_state.food)
					eater_state.synced_associated_physical_renders.append(food_state.render)
					eater_state.synced_associated_food_state.append(food_state)
	 
	# and now recalculate the values
	for eater_state: PuzzleController.EaterState in eater_states:
		eater_state.synced_happy = false
		
	Evaluator.new().evaluate(food_states, eater_states)
		
	# and finally update them
	for food_state: FoodState in food_states:
		food_state.render.update_happiness(food_state.synced_happy)
		
	var all_food_distributed = true
	for food_state: FoodState in food_states:
		if not food_state.assigned_eater:
			all_food_distributed = false
			
	var all_happy = true
	for eater_state: EaterState in eater_states:
		if not all_food_distributed:
			eater_state.eater_render.show_sad()
			eater_state.eater_render.set_hover_text("You can't keep food for yourself!", "red")
			all_happy = false
			continue
			
		var food_happy = true
		var food_unhappy_reason = ""
		var at_least_one_food = false
		for food: FoodState in eater_state.synced_associated_food_state:
			at_least_one_food = true
			food_happy = food_happy and food.synced_happy
			if not food.synced_happy:
				food_unhappy_reason += food.food.name + ": " + food.synced_happy_reason + "\n"
				
		if not at_least_one_food:
			eater_state.eater_render.show_sad()
			eater_state.eater_render.set_hover_text("This is not fair, I should get something!", "red")
			all_happy = false
		elif food_happy:
			eater_state.eater_render.show_happy()
			eater_state.eater_render.set_hover_text("This seems fair!", "dark_green")
		else:
			eater_state.eater_render.show_sad()
			eater_state.eater_render.set_hover_text("This is not fair! \n" + food_unhappy_reason, "red")
			all_happy = false
			
	if all_happy:
		serve_button.disabled = false
	else:
		serve_button.disabled = true

func started_hovering(it):
	hovering.append(it)

func stopped_hovering(it):
	hovering.erase(it)
	
func _ready() -> void:
	serve_button.pressed.connect(serve)
	music_player.connect("finished", Callable(self,"_on_loop_sound").bind(music_player))
	music_player.play()
	
	reset_button.pressed.connect(reset)
	
	serve_button.disabled = true

func _on_loop_sound(music_player):
	music_player.stream_paused = false
	music_player.play()

var animating = false
enum PuzzleAnimation {
	Feeding
}
var animation := PuzzleAnimation.Feeding

func serve():
	if animating: 
		return
		
	animating = true
	animation = PuzzleAnimation.Feeding
	serve_button.disabled = true
	
	var delay = 0
	for food: FoodState in food_states:
		var eat_render = food.render.create_drag_render()
		
		var eater_render
		for eater: EaterState in eater_states:
			if eater.eater == food.assigned_eater:
				eater_render = eater.eater_render
		
		var target_position = Vector2.ZERO
		if eater_render:
			target_position = eater_render.get_global_feed_position()
			
		var tween = create_tween()
		
		tween.tween_interval(delay)
		
		tween.tween_property(eat_render, "global_position", target_position, 0.75)\
			.set_trans(Tween.TRANS_BACK)
		
		tween.tween_callback(func(): eat_render.queue_free())
		
		# parallel tween
		tween = create_tween()
		tween.tween_interval(delay + 0.35)
		tween.tween_property(eat_render, "scale", Vector2.ZERO, 0.25)
		
		# parallel tween
		tween = create_tween()
		tween.tween_interval(delay + 0.6)
		tween.tween_callback(func(): feed_player.play())
		
		delay += 0.5
		
		food.render.queue_free()
		
	food_states.clear()
	get_tree().create_timer(delay + 1).timeout.connect(finished_feeding)
	get_tree().create_timer(delay).timeout.connect(func(): win_player.play())
	

var pending_cleanup = []
func finished_feeding():
	
	for eater: EaterState in eater_states:
		var tween = create_tween()
		tween.tween_property(eater.eater_render, "global_position", eater.eater_render.global_position - Vector2(1000, 0), 0.75)\
			.set_trans(Tween.TRANS_BACK)
	
	get_tree().create_timer(2).timeout.connect(finished_leaving)
	
	for eater: EaterState in eater_states:
		pending_cleanup.append(eater.eater_render)
		
	eater_states.clear()
	animating = false
	
	ready_for_next_level.emit()

func finished_leaving():
	for it in pending_cleanup:
		it.queue_free()
	pending_cleanup.clear()
	
	# call back puzzle complete? 

func reset(): 
	# call all food back to start?
	var food_container: Control = get_node("%FoodContainer")
	var food_width = 50
	var container_width = food_container.size.x
	var food_size = food_states.size() * food_width
	var remaining = container_width - food_size
	var left_pad = remaining / 2.0
	
	for food in food_states:
		food.render.position.x = left_pad + (food_states.find(food) * food_width)
		food.render.position.y = -50
		
		food.render.linear_velocity = Vector2.ZERO
		food.render.angular_velocity = 0
		food.render.constant_force = Vector2.ZERO
	
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		if hovering.size() == 1:
			dragging_physical = hovering[0]
			dragging_physical.freeze = true
			dragging_physical.visible = false
			dragging_render = dragging_physical.create_drag_render()
	if Input.is_action_just_released("click"):
		if dragging_render and dragging_physical:
			dragging_render.queue_free()
			dragging_physical.global_position = dragging_render.global_position
			dragging_physical.freeze = false
			dragging_physical.visible = true
			dragging_physical = null
			dragging_render = null
		
	if dragging_render:
		dragging_render.global_position = dragging_render.get_global_mouse_position()
	

static func create(parent: Node) -> PuzzleController: 
	var it = load("res://core/puzzle/puzzle_controller.tscn").instantiate()
	parent.add_child(it)
	return it

func start_level(level: Registry.Level, animate_in = true):
	serve_button.disabled = true
	
	load_eaters(level, animate_in)
	if animate_in:
		get_tree().create_timer(1.0).timeout.connect(func(): load_foods(level))
	
func load_foods(level: Registry.Level):
	var food_container: Control = get_node("%FoodContainer")
	var food_width = 50
	var container_width = food_container.size.x
	var food_size = level.foods.size() * food_width
	var remaining = container_width - food_size
	var left_pad = remaining / 2.0
	
	var delay = 0
	for food: Registry.Food in level.foods:	
		get_tree().create_timer(delay).timeout.connect(func(): 
			var render := FoodPhysicsRender.create(food_container)
			render.initialize(food, self)
			render.position.x = left_pad + (level.foods.find(food) * food_width)
			render.position.y = -50
			render.apply_impulse(Vector2(20,20) * randf(), Vector2(20, 20) * randf())
			all_food.append(render)
			
			var state = FoodState.new()
			state.food = food
			state.render = render
			food_states.append(state)
		)
		delay += 0.1

	get_tree().create_timer(delay + 0.2).timeout.connect(sync_state)
	
func load_eaters(level: Registry.Level, animate_in):
	var eater_cnt = level.eaters.size()
	var eater_width = 270
	var screen_width = 1152
	var eater_size = eater_cnt * eater_width
	var remaining = screen_width - eater_size
	var left_pad = remaining / 2.0
	
	for eater: Registry.Eater in level.eaters:
		var render := EaterRender.create(self)
		render.initialize(eater, self)
		render.show_sad()
		
		var final_pos = left_pad + (level.eaters.find(eater) * eater_width)
		if not animate_in:
			render.position.x = final_pos
		else:
			render.position.x = final_pos + 1000
			
			create_tween()\
				.tween_property(render, "position", Vector2(final_pos, render.position.y), 1).set_trans(Tween.TRANS_SPRING)
			
		var state = EaterState.new()
		state.eater = eater
		state.eater_render = render
		eater_states.append(state)
