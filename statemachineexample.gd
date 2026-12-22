extends Node

#This is an example script! not meant to be used or applied

class IdleState:
	var name: String = "Idle"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass

class RunState:
	var name: String = "Run"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass

func _ready() -> void:
	StateMachine.DefineStates([
		IdleState.new(),
		RunState.new()
	])
	StateMachine.Goto("Idle")

func _physics_process(_delta: float) -> void:
	var direction = Input.get_axis("ui_left", "ui_right")

	if direction != 0 and StateMachine.current_state != "Run":
		StateMachine.Goto("Run")
	elif direction == 0 and StateMachine.current_state != "Idle":
		StateMachine.Goto("Idle")
