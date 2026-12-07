extends Node

## Emitted when a transition has finished "going in" -- i.e., the screen is visible.
signal faded_in
## Emitted when a transition has finished "going out" -- i.e., the screen is obscured.
signal faded_out

## Reference the main scene that everything is contained in, as specified in the
## Project/Project Settings under General/Application/Run.MainScene.
var _parent_scene

#region Scenes
## Holder for the path to the scene we've been requested to load.
var _scene_path:String

## If this has something in it, then pass this off to that scene
var _sub_node

## Points to the current scene being displayed.
var _curr_scene:Node
#endregion

#region Transition
var transition_layer

## The current transition being used
var _current_transition:Transition
var _tin_location:String
var _reverse_in:bool = false

var _load_after_fade_out:bool = false
var _fade_out_complete:bool = false

var _transitions:Dictionary[String, String] = {}
#endregion

func _init():
	# Transition system will ALWAYS be available to run, no matter what.
	# Otherwise, how do we get out of a paused menu when a player selects "quit"?
	process_mode = Node.PROCESS_MODE_ALWAYS
##

func _ready():
	# This will be turned on and off at-will when scenes need to be loaded
	set_process(false)
	# This will never be turned on
	set_physics_process(false)
	
	transition_layer = $TransitionCanvasLayer
	
	# Grab from the prefabs
	for folder in DirAccess.open("prefabs/transitions").get_directories():
		for file in DirAccess.open("prefabs/transitions/" + folder).get_files():
			if ".tscn" in file:
				var trans_name = file.split(".")[0]
				_transitions[trans_name] = "prefabs/transitions/" + folder + "/" + file
				break
			##
		##
	##
##

func _process(_delta):
	# Hang on to the reference of _parent_scene
	if _parent_scene == null:
		_parent_scene = get_parent().get_node("/root/MainScene")
	##
	
	var progress = []
	
	var thread_status:int = ResourceLoader.load_threaded_get_status(_scene_path, progress)
	
	# if it's not done or loaded
	if thread_status == 2:
		push_error("An error has occured loading ", _scene_path, "!")
		return # stop!
	elif thread_status == 0:
		push_error("The scene is invalid or not loaded properly! Provided path: ", _scene_path)
		return # stop!
	##
	
	progress = progress[0]
	if _current_transition != null:
		_current_transition.loading_progress(progress)
	##
	
	if progress >= 1 and _fade_out_complete:
		_fade_out_complete = false
		
		# get the new scene from the resource loader and instantiate it
		var new_scene = ResourceLoader.load_threaded_get(_scene_path).instantiate()
		
		# set the current scene to invisible and turn it off
		if _sub_node == null and _curr_scene != null:
			_curr_scene.process_mode = Node.PROCESS_MODE_DISABLED
			_curr_scene.visible = false
			_curr_scene.free_scene() # we don't care after this point
		##
		
		if _sub_node == null:
			_curr_scene = new_scene
			_parent_scene.add_child(new_scene)
		else:
			_sub_node.replace_scene(new_scene)
			_sub_node = null
		##
		
		if _current_transition != null:
			_current_transition.play_transition(Transition.DIRECTION.IN)
		##
		
		# Turn off the capture
		if _current_transition != null:
			_current_transition.mouse_filter = Control.MOUSE_FILTER_PASS
		##
		
		# stop from coming back here
		set_process(false)
	##
##

func _finished_transition(fade_in:Transition.DIRECTION):
	if fade_in == Transition.DIRECTION.OUT:
		faded_out.emit()
		_fade_out_complete = true
		
		if _sub_node:
			_sub_node.free_sub_scene()
		##
		
		if _load_after_fade_out:
			_initialize_resource_loader()
		##
	else:
		faded_in.emit()
		_current_transition.queue_free()
		_current_transition = null
	##
##

func _initialize_resource_loader() -> bool:
	# async loading initialization...
	var error = ResourceLoader.load_threaded_request(_scene_path)
	
	# if there's an error, break out and report -- DO NOT CONTINUE!
	if error:
		push_error("Unable to load scene as a request: %s!" % _scene_path)
		return false
	##
	
	# Turn on the process function now that everything is set-up!
	set_process(true)
	
	return true
##

func _initialize_and_fire_transition(transition:String):
	# If it's not null yet, tell the last one to free itself quietly!
	if _current_transition != null:
		_current_transition.mouse_filter = Control.MOUSE_FILTER_STOP
		_current_transition.finished_transition.disconnect(_finished_transition)
		_current_transition.free_on_finished()
	##
	
	# Transitions should always be lightweight and no more than a few KB at max
	var resource = load(_transitions[transition])
	
	if resource == null:
		push_error("Error: Transition was unable to be loaded!")
		return
	##
	
	_current_transition = resource.instantiate()
	
	transition_layer.add_child(_current_transition)
	_current_transition.finished_transition.connect(_finished_transition)
	_current_transition.clean_on_finished = false
	_fade_out_complete = false
	_current_transition.play_transition(Transition.DIRECTION.OUT)
##

func change_scene(scene_path:String, tout_key:String, full_trans_out:bool, tin_key:String = ""):
	_scene_path = scene_path
	_initialize_and_fire_transition(tout_key)
	_load_after_fade_out = full_trans_out
	
	if len(tin_key) == 0:
		_reverse_in = true
	else:
		_reverse_in = false
		_tin_location = tin_key
	##
##

func change_subscene(scene_path:String, sub_node, tin_key:String,
						full_trans_out:bool = false, tout_key:String = ""):
	_scene_path = scene_path
	_sub_node = sub_node
	_initialize_and_fire_transition(tout_key)
	_load_after_fade_out = full_trans_out
	
	if len(tin_key) == 0:
		_reverse_in = true
	else:
		_reverse_in = false
		_tin_location = tin_key
	##
##

func change_scene_no_anim(scene_path:String):
	_scene_path = scene_path
	_fade_out_complete = true
	_initialize_resource_loader()
##

func change_subscene_no_anim(scene_path:String, sub_node:NodeScene):
	_scene_path = scene_path
	_sub_node = sub_node
	_fade_out_complete = true
	_initialize_resource_loader()
##

func change_sub_control_scene_no_anim(scene_path:String, sub_node:ControlScene):
	_scene_path = scene_path
	_sub_node = sub_node
	_fade_out_complete = true
	_initialize_resource_loader()
##
