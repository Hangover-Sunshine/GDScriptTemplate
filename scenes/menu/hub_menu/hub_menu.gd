extends ControlScene

func _ready():
	super()
	get_tree().paused = false
	await get_tree().process_frame
	SceneTransitionHolder.change_sub_control_scene_no_anim("res://scenes/menu/splash/menu_splash.tscn", self)
##
