extends Node

#@onready var camera = get_viewport().get_camera_3d()
@onready var player = $"../PhysicRig/HeadRigid"
@onready var camera = $"../../PlayerCamera3D"

var cameraoffest:Vector3 = Vector3(30,0,0)
var camerarotation:Vector3 = Vector3(20,90,00)
var followspeed:float = 15

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(camera.global_position)
	print("ready!")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update(player,delta)
	





func set_view(new_offset, new_rotation):
	cameraoffest = new_offset
	camerarotation = new_rotation

func update(player,delta):
	var player_position:Vector3 = player.get_global_transform_interpolated().origin
	var target_position:Vector3 = player_position + cameraoffest
	var weight: float = 1.0 - exp(-followspeed * delta)
	
	camera.global_position = camera.global_position.lerp(target_position, weight)

	camera.rotation_degrees = camera.rotation_degrees.lerp(camerarotation , weight)
	
