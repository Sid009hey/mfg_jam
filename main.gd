extends Node2D

@onready var resScreen = $resetscreens

func _process(delta) -> void:
	if Global.resCount == 1:	
		Global.points = 0
		Global.roundno = 0
		Global.hlow = 0
		Global.partyscore = 0
		Global.resCount = 0
	else:
		pass
