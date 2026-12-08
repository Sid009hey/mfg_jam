extends Control
@onready var qtext:Label = $qtext
@onready var Bs = $Buttonsprite
@onready var gethorl = $"../../../Control"

var m = true

func _ready() -> void:
	while m == true:
		visible = true
		qtext.text = ["I","J","K","L"].pick_random()
		await get_tree().create_timer(1.74).timeout
		m = false
		if m == false:
			queue_free()
			

func _process(delta):
	if Input.is_action_just_pressed("interact_"+qtext.text.to_lower()):
		print(qtext.text+" press")
		Bs.self_modulate = Color.GREEN
		await get_tree().create_timer(0.1).timeout
		queue_free()
		Global.points += 10
		print(Global.points)
	elif Input.is_action_just_pressed("interact_i") or Input.is_action_just_pressed("interact_j") or Input.is_action_just_pressed("interact_k") or Input.is_action_just_pressed("interact_l"):
		print("gone gone tonight")
		Bs.self_modulate = Color.MAGENTA
		await get_tree().create_timer(0.1).timeout
		
		Global.points -= 1
		$"../../../../../resetscreens".visible = true
		set_process(false)
		await get_tree().create_timer(0.7).timeout
		get_tree().change_scene_to_file("res://mainui.tscn")
		print("what")
		queue_free()
