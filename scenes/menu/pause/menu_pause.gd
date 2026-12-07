extends ControlScene

# Buttons
func _on_button_play_pressed():
	get_tree().paused = false
	get_parent().visible = false
##

func _on_button_settings_pressed():
	visible = false
	$"../MenuSettings".visible = true
##

func _on_button_exit_pressed():
	get_parent().get_parent().process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = false
	SceneTransitionHolder.change_scene("res://scenes/menu/hub_menu/hub_menu.tscn", "simple_fade", true)
##
