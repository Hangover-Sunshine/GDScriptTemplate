extends ControlScene

# Buttons
func _on_button_play_pressed():
	SceneTransitionHolder.change_scene("res://scenes/gameplay/placeholder/gp_placeholder.tscn", "simple_fade", true)
##

func _on_button_exit_pressed():
	SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/main/menu_main.tscn", get_parent())
##
