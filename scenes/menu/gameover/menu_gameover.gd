extends ControlScene

func _ready():
	if PlayerPrefs.game_won:
		$MC_Gameover/VBox_Components/Label_Header.text = "Congratulations! You Win!"
	else:
		$MC_Gameover/VBox_Components/Label_Header.text = "GAMEOVER --- You Lose!"
	##
##

# Buttons
func _on_button_play_pressed():
	SceneTransitionHolder.change_scene("res://scenes/gameplay/placeholder/gp_placeholder.tscn", "simple_fade", true)
##

func _on_button_exit_pressed():
	SceneTransitionHolder.change_scene("res://scenes/menu/hub_menu/hub_menu.tscn", "simple_fade", true)
##
