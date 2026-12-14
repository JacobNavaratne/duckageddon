extends Node2D

var level = 1
var seconds = 0
var level_transitioning = false

@onready var seconds_label = $CanvasLayer/SecondsLabel
@onready var level_label = $CanvasLayer/LevelLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_lvl()
	update_seconds()
	while true:
		await get_tree().create_timer(1.0).timeout
		seconds += 1
		update_seconds()

func duck_amount_check(level): 
	if level >= 10: 
		return (round(pow(1.95, level))) - 150
	elif level >= 5:
		return round(pow(1.95, level))
	else: 
		return (randf_range(25,40)) + (round(pow(1.95, level)))

func start_lvl():
	level_transitioning = false
	update_level_label()
	for i in range(duck_amount_check(level)):
		var duck = preload("res://DucklingAssets/duckling.tscn")
		var instance = duck.instantiate()
		instance.duck_clicked.connect(_on_duck_clicked)
		add_child(instance)
		instance.global_position = Vector2(randf_range(50, 1102), randf_range(50, 598))
		instance.add_to_group("ducks")
	var cat = preload("res://cat.tscn")
	var cat_instance = cat.instantiate()
	cat_instance.cat_found.connect(_on_cat_found)
	add_child(cat_instance)
	cat_instance.add_to_group("cat")
	cat_instance.global_position = Vector2(randf_range(50, 1102), randf_range(50, 598))

func level_end():
	if level < 11:
		var ducks = get_tree().get_nodes_in_group("ducks")
		for duck in ducks:
			duck.queue_free()
		var cats = get_tree().get_nodes_in_group("cat")
		for cat in cats: 
			cat.queue_free()
		level += 1
		start_lvl()
	else: 
		var end_screen = load("res://end_screen.tscn").instantiate()
		end_screen.final_seconds = seconds
		get_tree().root.add_child(end_screen)
		get_tree().current_scene.queue_free()
		get_tree().current_scene = end_screen

func update_seconds():
	seconds_label.text = str(seconds) + " seconds"

func update_level_label():
	level_label.text = "Level " + str(level)

func _on_duck_clicked():
	seconds += 2
	update_seconds()

func _on_cat_found():
	if level_transitioning: 
		return 
	level_transitioning = true
	$CatMeow.play()
	level_end()
