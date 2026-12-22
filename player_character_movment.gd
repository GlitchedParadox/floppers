extends RigidBody3D

#DefineStatements
@onready var is_in_water:bool = false

##MovementSettings(inwater)
var normal_accel:float = 1
var sprint_accel:float = 2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
