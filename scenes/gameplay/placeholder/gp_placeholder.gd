extends ControlScene

# Press LMB/RMB to Win/Lose
func _input(event):
	if get_tree().paused == false and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			PlayerPrefs.game_won = true
			SceneTransitionHolder.change_scene_no_anim("res://scenes/menu/gameover/menu_gameover.tscn")
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			PlayerPrefs.game_won = false
			SceneTransitionHolder.change_scene_no_anim("res://scenes/menu/gameover/menu_gameover.tscn")
		##
	##
	
	if event.is_action_pressed("pause"):
		get_tree().paused = !get_tree().paused
		$PauseLayer/MenuSettings.visible = false
		$PauseLayer/MenuPause.visible = true
		$PauseLayer.visible = get_tree().paused
	##
##
