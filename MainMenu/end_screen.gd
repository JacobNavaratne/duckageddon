extends Control
var final_seconds = 0
@onready var final_seconds_label = $finalseconds


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	final_seconds_label.text = "Well done!\nYou finally finished the Game!\nYou completed all 11 levels!\nYou completed the whole game in:\n" + str(final_seconds) + " seconds!"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://MainMenu/main_menu.tscn")
