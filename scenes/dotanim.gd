extends TextureRect

@export var speed := 30.0   # pixels per second, downward
var tile_h := 0.0

func _ready():
	tile_h = texture.get_height()
	# Switch off the anchors so the script can move the node.
	set_anchors_preset(Control.PRESET_TOP_LEFT)
	var parent_size = get_parent().size
	size = Vector2(parent_size.x, parent_size.y + tile_h)
	position = Vector2(0, -tile_h)

func _process(delta):
	position.y += speed * delta
	if position.y >= 0.0:
		position.y -= tile_h
