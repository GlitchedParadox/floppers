extends Node3D

@onready var PhysicRig = $PhysicRig
@onready var waterDetector = $StateDetection

var bodies: Array[RigidBody3D] = []
var starting_transfforms: Array[Transform3D] = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
