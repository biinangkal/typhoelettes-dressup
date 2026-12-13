extends CanvasLayer

var wipe: ColorRect
var busy := false

func _ready():
	layer = 100
	wipe = ColorRect.new()
	wipe.color = Color("#C9A0A8")
	wipe.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(wipe)
	_park()

func _park():
	var s = get_viewport().get_visible_rect().size
	wipe.size = s
	wipe.position = Vector2(-s.x, 0)

func change_scene(path: String):
	if busy:
		return
	busy = true
	wipe.mouse_filter = Control.MOUSE_FILTER_STOP
	_park()
	var s = get_viewport().get_visible_rect().size

	var t = create_tween()
	t.tween_property(wipe, "position:x", 0.0, 0.45)\
	 .set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	await t.finished

	get_tree().change_scene_to_file(path)
	await get_tree().process_frame

	var t2 = create_tween()
	t2.tween_property(wipe, "position:x", s.x, 0.45)\
	 .set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	await t2.finished

	_park()
	wipe.mouse_filter = Control.MOUSE_FILTER_IGNORE
	busy = false
