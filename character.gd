extends Control

signal started_talking(character)

const ART := "res://assets/ui/characterselect/"
@export var character_name := "angela"

@onready var face: TextureButton = $FaceButton
@onready var bubble: TextureRect = $ChatBubble

var face_normal: Texture2D
var face_smile: Texture2D
var talking := false
var face_tween: Tween
var bubble_tween: Tween
var bubble_rest: Vector2

func _ready() -> void:
	face_normal = load(ART + character_name + "1.png")
	face_smile = load(ART + character_name + "2.png")
	face.texture_normal = face_normal
	bubble.texture = load(ART + "charselbubbles/" + character_name + "3.png")

	face.pivot_offset = face.size / 2
	bubble.pivot_offset = Vector2(bubble.size.x / 2, bubble.size.y)
	bubble_rest = bubble.position
	bubble.hide()

	face.mouse_entered.connect(_on_hover)
	face.mouse_exited.connect(_on_unhover)
	face.pressed.connect(_on_face_pressed)

func scale_face(target: float, time := 0.1) -> void:
	if face_tween:
		face_tween.kill()
	face_tween = create_tween()
	face_tween.tween_property(face, "scale", Vector2.ONE * target, time)

func _on_hover() -> void:
	if not talking:
		scale_face(0.95)

func _on_unhover() -> void:
	if not talking:
		scale_face(1.0)

func _on_face_pressed() -> void:
	if talking:
		return
	talking = true
	started_talking.emit(self)
	face.texture_normal = face_smile

	scale_face(0.9, 0.08)
	face_tween.tween_property(face, "scale", Vector2.ONE, 0.25)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	bubble.position = bubble_rest + Vector2(0, 50)
	bubble.scale = Vector2.ONE * 0.6
	bubble.modulate.a = 0.0
	bubble.show()

	if bubble_tween:
		bubble_tween.kill()
	bubble_tween = create_tween().set_parallel()
	bubble_tween.tween_property(bubble, "position", bubble_rest, 0.4)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	bubble_tween.tween_property(bubble, "scale", Vector2.ONE, 0.4)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	bubble_tween.tween_property(bubble, "modulate:a", 1.0, 0.2)

func dismiss() -> void:
	talking = false
	face.texture_normal = face_normal
	bubble.hide()
	scale_face(1.0)
