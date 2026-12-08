extends Sprite2D

func _ready() -> void:
	if Global.hlow == 1:
		self_modulate = Color.SEA_GREEN
	else:
		self_modulate = Color.INDIAN_RED	
	pass 
