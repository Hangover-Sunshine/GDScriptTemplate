extends ControlScene

@onready var is_splashed = false

# Disclaimer Animation
func _on_ap_labels_animation_finished(anim_name):
	if anim_name == "FadeIn":
		is_splashed = true
	##
##

# Press ANY BUTTON To CONTINUE
func _input(event):
	if event.is_pressed() and is_splashed == true:
		SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/main/menu_main.tscn", get_parent())
	##
##
