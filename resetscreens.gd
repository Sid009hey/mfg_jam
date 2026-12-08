extends Sprite2D

func _process(delta: float) -> void:
	if visible == true:
		Global.resCount += 1
