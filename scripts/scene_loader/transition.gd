class_name Transition extends Control

enum DIRECTION {
	IN,
	OUT
}

signal finished_transition(fade_in:DIRECTION)

var clean_on_finished:bool = false

func loading_progress(progress:float):
	pass
##

func play_transition(fade_in:DIRECTION):
	pass
##

func free_on_finished():
	queue_free()
##
