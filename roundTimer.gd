extends ProgressBar

func _ready() -> void:
	max_value = 10
	value = 10

func _process(delta: float) -> void:
#	print("tick")
	procmake(delta)
		
func reset_bar(val):
	value = val
	
func procmake(delta):	
	if value > 0:
		value -= delta
	else:
		print("song are up!")
		reset_bar(10.0)
		_process(delta)
		print("timer out")
		Global.roundno += 1
		get_tree().change_scene_to_file("res://blackscreen.tscn")
		
