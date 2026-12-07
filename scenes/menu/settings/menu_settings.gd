extends ControlScene

@export var play_settings:bool = false

# Buttons
func _on_button_leave_pressed():
	if play_settings:
		visible = false
		$"../MenuPause".visible = true
	else:
		SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/main/menu_main.tscn", get_parent())
	##
##

# Toggles
func _on_cb_fullscreen_toggled(toggled_on):
	GameSettings.FullScreen = toggled_on
	if GameSettings.FullScreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)
	##
##
