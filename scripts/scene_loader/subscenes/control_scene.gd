class_name ControlScene extends Control

var curr_scene

func _ready():
	# Provide the hook for scene_loader's signals here, let thee user override them if necessary.
	pass
##

func replace_scene(packedScene):
	if curr_scene == null:
		curr_scene = packedScene
	else:
		curr_scene.free_scene()
		curr_scene = packedScene
	##
	add_child(curr_scene)
##

func free_scene():
	self.queue_free()
##
