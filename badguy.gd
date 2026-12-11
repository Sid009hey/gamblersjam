extends AnimatedSprite2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("pressed")
		$Area2D/explo.visible = true
		$Area2D/aimer.modulate = Color.GREEN
		
		await get_tree().create_timer(0.6).timeout
		$Area2D/aimer.modulate = Color.WHITE
		$Area2D/explo.visible = false
		Global.points+=10
		if Global.points > 999:
			print("beat")
			get_tree().change_scene_to_file("res://blackscenes/black_scn_3.tscn")

func _on_area_2d_mouse_entered() -> void:
	self_modulate = Color.INDIAN_RED # Replace with function body.
	$Area2D/aimer.visible = true

func _on_area_2d_mouse_exited() -> void:
	self_modulate = Color.WHITE # Replace with function body.
	$Area2D/aimer.visible = false
	$Area2D/aimer.modulate = Color.WHITE
