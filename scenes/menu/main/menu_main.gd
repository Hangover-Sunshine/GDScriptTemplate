extends ControlScene

# Buttons
func _on_button_play_pressed():
	SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/pregame/menu_pregame.tscn", get_parent())
##

func _on_button_settings_pressed():
	SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/settings/menu_settings.tscn", get_parent())
##

func _on_button_exit_pressed():
	get_tree().quit()
##
