extends Sprite2D

func _process(delta: float) -> void:
	
	pass


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("pressed")
		get_tree().change_scene_to_file("res://main.tscn")


func _on_area_2d_mouse_entered() -> void:
	self_modulate = Color.AQUAMARINE
	pass # Replace with function body.


func _on_area_2d_mouse_exited() -> void:
	self_modulate = Color.WHITE
	pass # Replace with function body.
