extends Node

var statemachine = {}
var current_state: String = ""

func _init(new_states:Array = [], initial:String = "") -> void:
	if new_states.size() > 0:
		DefineStates(new_states)
	if initial != "":
		current_state = initial

func DefineStates(new_states) -> void:

	statemachine.clear()

	for state in new_states:
		statemachine[state.name] = state

	if current_state == "" and new_states.size() > 0:
		current_state = new_states[0].name


func Goto(state_name):
	var old_state_name = self.current_state
	var old_state = statemachine.get(old_state_name)
	var next_state = statemachine.get(state_name)

	if not next_state:
		push_error("itswrong" + state_name)
		return

	var valid:bool = true
	if next_state.has_method("enter"):
		valid = next_state.enter(old_state_name)


	if valid:
		self.current_state = state_name
		if old_state and old_state.has_method("completed"):
			old_state.completed()

	else:
		self.current_state = old_state_name
