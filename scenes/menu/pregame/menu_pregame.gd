extends ControlScene

# Buttons
func _on_button_play_pressed():
	SceneLoader.change_scene("res://scenes/gameplay/placeholder/gp_placeholder.tscn", "simple_fade", true)
##

func _on_button_exit_pressed():
	SceneLoader.change_subscene_no_anim("res://scenes/menu/main/menu_main.tscn", get_parent())
##
