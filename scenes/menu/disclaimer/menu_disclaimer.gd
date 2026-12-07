extends ControlScene

@onready var is_disclaimed = false
var pressed:bool = false

# Disclaimer Animation
func _on_ap_labels_animation_finished(anim_name):
	if anim_name == "FadeIn":
		is_disclaimed = true
	##
##

# Press ANY BUTTON To CONTINUE
func _input(event):
	if pressed == false and event.is_pressed() and is_disclaimed == true:
		pressed = true
		SceneTransitionHolder.change_scene("res://scenes/menu/hub_menu/hub_menu.tscn", "simple_fade", true)
	##
##
