extends Node

const TRANSITION_SCENE = preload("res://transition.tscn")

var history: Array[String] = []
var is_transitioning: bool = false

func go_to(next_scene_path: String) -> void:
	if is_transitioning or next_scene_path == "":
		return
	
	# Save the current scene path so the Back button knows where to return
	var current_scene = get_tree().current_scene
	if current_scene and current_scene.scene_file_path != "":
		history.append(current_scene.scene_file_path)
		
	_play_transition_and_switch(next_scene_path)

func go_back() -> void:
	if is_transitioning or history.is_empty():
		return
	
	# Grab the last visited scene and remove it from history
	var previous_scene_path = history.pop_back()
	_play_transition_and_switch(previous_scene_path)

func _play_transition_and_switch(target_path: String) -> void:
	is_transitioning = true
	
	var trans = TRANSITION_SCENE.instantiate()
	get_tree().root.add_child(trans)
	
	# Wait for fade/wipe-in (adjust 0.4 to match your transition's duration)
	await get_tree().create_timer(0.4).timeout
	
	get_tree().change_scene_to_file(target_path)
	
	# Wait for fade/wipe-out, then remove the transition overlay
	await get_tree().create_timer(0.4).timeout
	if is_instance_valid(trans):
		trans.queue_free()
		
	is_transitioning = false
