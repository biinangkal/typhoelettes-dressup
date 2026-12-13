extends Control

@onready var plaque = $TitlePlaque
@onready var dressup = $TitleDressup
@onready var typhoe = $TitleTyphoelettes
@onready var by = $TitleByBi

@onready var start_btn = $start_btn
@onready var options_btn = $options_btn
@onready var gallery_btn = $gallery_btn

func _ready():
	# 1. Animate Title Parts (dropping down from above)
	var parts = [plaque, dressup, typhoe, by]
	var end_pos = {}
	for p in parts:
		end_pos[p] = p.position
		p.pivot_offset = p.size / 2
		p.modulate.a = 0.0
		p.position.y -= 80
		p.scale = Vector2(0.5, 0.5)

	# 2. Setup Buttons (rising up slightly from below)
	var buttons = [start_btn, options_btn, gallery_btn]
	var btn_end_pos = {}
	for b in buttons:
		btn_end_pos[b] = b.position
		b.pivot_offset = b.size / 2
		b.modulate.a = 0.0
		b.position.y += 40 # Starts slightly lower so it pops UP
		b.scale = Vector2(0.5, 0.5)

	var t = create_tween().set_parallel(true)
	var delay = 0.0
	
	# Title sequence
	for p in parts:
		t.tween_property(p, "position:y", end_pos[p].y, 0.6)\
		 .set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		t.tween_property(p, "modulate:a", 1.0, 0.3).set_delay(delay)
		delay += 0.15
		t.tween_property(p, "scale", Vector2.ONE, 0.6)\
		 .set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	# Button sequence (continues right after the title finishes!)
	for b in buttons:
		t.tween_property(b, "position:y", btn_end_pos[b].y, 0.5)\
		 .set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		t.tween_property(b, "modulate:a", 1.0, 0.25).set_delay(delay)
		t.tween_property(b, "scale", Vector2.ONE, 0.5)\
		 .set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		delay += 0.20 # Staggers Start -> Options -> Gallery

func _on_start_btn_pressed():
	await get_tree().create_timer(0.15).timeout  
	Transition.change_scene("res://scenes/model_select.tscn")


func _on_options_btn_pressed():
	await get_tree().create_timer(0.15).timeout
	Transition.change_scene("res://scenes/options.tscn")


func _on_gallery_btn_pressed():
	await get_tree().create_timer(0.15).timeout
	Transition.change_scene("res://scenes?gallery.tscn")
