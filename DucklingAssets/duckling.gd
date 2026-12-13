extends Node2D
var direction = Vector2.ZERO
signal duck_clicked

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(randf_range(0.1, 0.4)).timeout
	$AnimatedSprite2D.play("default")
	travel_rand()
	while true: 
		await get_tree().create_timer(randf_range(0.0,3.9)).timeout
		travel_rand()

func travel_rand():
	var angle = randf_range(0.0, 360.0)
	direction = Vector2.RIGHT.rotated(deg_to_rad(angle))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * randf_range(38,63) * delta
	if position.x <= 20 or position.x >= 1132: 
		direction.x *= -1
	if position.y <= 20 or position.y >= 628:
		direction.y *= -1

# func _on_body_entered(body):
	# if body.name == "Player":
		# get_tree().current_scene.add_point()
		# jump_sound.play()
		# respawn()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			duck_clicked.emit()
			queue_free()
