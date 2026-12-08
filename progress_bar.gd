extends ProgressBar


func _ready() -> void:
	max_value = 2
	value = 2

func _process(delta: float) -> void:
#	print("tick")
	procmake(delta)
		
func reset_bar(val):
	value = val
	
func procmake(delta):	
	if value > 0:
		value -= delta
	else:
		print("5 seconds are up!")
		reset_bar(2.0)
		_process(delta)
		print("kill")
		
