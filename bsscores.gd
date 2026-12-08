extends Control

@onready var score1:Label = $score_ear
@onready var score2:Label = $score2

func _ready() -> void:
	score1.text = str(Global.calcPoint())
	score2.text = str(Global.roundno)
	pass
