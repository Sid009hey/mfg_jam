extends Control

@onready var ptext:Label = $Label
@onready var rmtext:Label = $roundmarker
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	ptext.text = str(Global.points)
	rmtext.text = "SET:\n"+str(Global.roundno)+"/11"
	
