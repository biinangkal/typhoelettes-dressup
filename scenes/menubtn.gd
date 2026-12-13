extends TextureButton

@export_file("*.tscn") var target_scene: String

@onready var star1 = $Star1
@onready var star2 = $Star2

func _ready() -> void:
	await get_tree().process_frame
	
	# Center pivots so the button and stars rotate/scale from their middles
	pivot_offset = size / 2
	star1.pivot_offset = star1.size / 2
	star2.pivot_offset = star2.size / 2
	
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)
	pressed.connect(_on_pressed)

func _on_mouse_entered() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	# Scale button down slightly with a bounce
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.2)
	# Tilt the two stars in opposite directions
	tween.tween_property(star1, "rotation_degrees", -10.0, 0.25)
	tween.tween_property(star2, "rotation_degrees", 15.0, 0.25)

func _on_mouse_exited() -> void:
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	# Bounce back to normal size and upright stars
	tween.tween_property(self, "scale", Vector2.ONE, 0.2)
	tween.tween_property(star1, "rotation_degrees", 0.0, 0.25)
	tween.tween_property(star2, "rotation_degrees", 0.0, 0.25)

func _on_button_down() -> void:
	# Press even deeper when clicked
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(0.90, 0.90), 0.08)
	tween.tween_property(star1, "rotation_degrees", -20.0, 0.25)
	tween.tween_property(star2, "rotation_degrees", 25.0, 0.25)

func _on_button_up() -> void:
	# Return to the hovered scale when released
	var tween = create_tween().set_parallel(true).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.15)
	tween.tween_property(star1, "rotation_degrees", -10.0, 0.25)
	tween.tween_property(star2, "rotation_degrees", 15.0, 0.25)

func _on_pressed() -> void:
	if target_scene != "":
		get_tree().change_scene_to_file(target_scene)
