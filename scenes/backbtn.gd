extends TextureButton

@export_file("*.tscn") var target_scene: String

func _ready() -> void:
	await get_tree().process_frame
	
	# Center pivot so the circular button scales and tilts from its middle
	pivot_offset = size / 2
	
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)
	pressed.connect(_on_pressed)

func _on_mouse_entered() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.2)


func _on_mouse_exited() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "scale", Vector2.ONE, 0.2)

func _on_button_down() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(0.90, 0.90), 0.08)

func _on_button_up() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.15)

func _on_pressed() -> void:
	await get_tree().create_timer(0.15).timeout
	Transition.change_scene("res://scenes/main_menu.tscn")
