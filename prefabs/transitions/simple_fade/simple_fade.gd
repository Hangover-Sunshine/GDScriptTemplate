class_name SimpleFade extends Transition

@onready var ap = $AnimationPlayer

var _fade_dir:DIRECTION

func play_transition(fade_in:DIRECTION):
	if fade_in == DIRECTION.IN:
		ap.play("fade_in")
	else:
		ap.play("fade")
	##
	_fade_dir = fade_in
##

func finished_animation():
	finished_transition.emit(_fade_dir)
##
