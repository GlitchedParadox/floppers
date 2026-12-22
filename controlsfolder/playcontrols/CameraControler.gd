extends Node

#@onready var camera = get_viewport().get_camera_3d()
@onready var player = $".."
@onready var camera = $"../../PlayerCamera3D"

var cameraoffest:Vector3 = Vector3(0,0,0)
var camerarotation:Vector3 = Vector3(20,0,00)
var followspeed:float = 5.0 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(camera.global_position)
	print("ready!")
	while is_inside_tree():
		await get_tree().create_timer(1)
		print(str(player.global_position))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update(player,delta)
	





func set_view(new_offset, new_rotation):
	cameraoffest = new_offset
	camerarotation = new_rotation

func update(player,delta):
	var player_position:Vector3 = player.global_position
	var target_position:Vector3 = player_position + cameraoffest

	camera.global_position = camera.global_position.lerp(target_position,min(followspeed * delta, 1.0))

	camera.rotation_degrees = camera.rotation_degrees.lerp(camerarotation,min(followspeed * delta, 1.0))
	
