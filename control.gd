extends Control

@onready var low = $low
@onready var high = $high
var qte_scn = preload("res://quicktime.tscn")
var singerDec = 0

func _ready() -> void:
	while true:
		await get_tree().create_timer(1.9).timeout
		var singerDec = [1, 0].pick_random()
		Global.hlow = singerDec
		if singerDec == 1:
			Global.fade_in(high, 0.2)
			spawnQTE()
			await Global.fade_out(low, 0.5)
		else:
			Global.fade_out(high, 0.2)
			spawnQTE()
			await Global.fade_in(low, 0.5)
			
		
		print("Fade complete!")
		print(singerDec)

func spawnQTE():
	var childCount = 0
	var qtes = qte_scn.instantiate()
	
	var random_x = randf_range(0, 752)
	var random_y = randf_range(0, 200)
	qtes.position = Vector2(random_x,random_y)
	
	childCount = get_child_count()
	print("child:",childCount)
	add_child(qtes)
	if childCount > 2:
		await get_tree().create_timer(2.0).timeout
		get_child(-1).queue_free()
