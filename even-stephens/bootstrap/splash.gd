extends Node

@onready
var start_button: Button = $Button
@onready
var layer: Node = $DropLayer

@onready
var music_player: AudioStreamPlayer2D = %MusicPlayer

func _ready() -> void:
	start_button.pressed.connect(func(): 
		get_tree().change_scene_to_file("res://bootstrap/quick/quick_puzzle_bootstrap.tscn")
	)
	music_player.connect("finished", Callable(self,"_on_loop_sound").bind(music_player))
	music_player.play()
	
	get_tree().create_timer(0).timeout.connect(spawn_food)
	get_tree().create_timer(1).timeout.connect(spawn_food)
	get_tree().create_timer(2).timeout.connect(spawn_food)

var sprites = [
	"res://assets/kenney_food/apple.png",
	"res://assets/kenney_food/apple-half.png",
	"res://assets/kenney_food/frappe.png"

]

	
func spawn_food():
	var render = load("res://core/food/splash_render.tscn").instantiate()
	layer.add_child(render)
	render.position = Vector2(randf_range(150, 1000), -25)
	render.sprite.texture = load(sprites.pick_random())
	
	get_tree().create_timer(randf_range(1, 2)).timeout.connect(spawn_food)

func _on_loop_sound(music_player):
	music_player.stream_paused = false
	music_player.play()
