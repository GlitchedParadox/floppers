extends Node



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

func smooth_angle(current:float,target:float,weight:float) -> float:
	var diff = wrapf(target - current, -PI, PI)
	return current + diff * min(weight, 1.0)


func update(player,delta: float):

	if FishClipboard.IsInWater == true:
		return

	var viewport = player.get_viewport()
	var camera = viewport.get_camera_3d()
	var mouse_2d = viewport.get_mouse_position()

	var ray_origin = camera.project_ray_origin(mouse_2d)
	var ray_dir = camera.project_ray_normal(mouse_2d)

	if abs(ray_dir.x) > 0.0001 :
		var t = -ray_origin.x / ray_dir.x
		var mouse_world_pos = ray_origin + (ray_dir * t)

		var diff = mouse_world_pos - player.global_position
		var target_angle = atan2(-diff.y, diff.z)

		var rot = player.rotation
		rot.x = smooth_angle(rot.x, target_angle, FishClipboard.turn_speed * delta)
		player.rotation = rot
	

	var foward_input = 0
	var strafe_input = 0

	#MOVE LOGIC
	if Input.is_key_pressed(KEY_W):
		foward_input = foward_input + 1


	if Input.is_key_pressed(KEY_S):
		foward_input = foward_input - 0.5


	if Input.is_key_pressed(KEY_A):
		strafe_input = strafe_input -0.7


	if Input.is_key_pressed(KEY_D):
		strafe_input = strafe_input + 0.7


	var move_dir = (player.transform.basis.z * foward_input) + (player.transform.basis.y*strafe_input)
	move_dir.x = 0 #Prevents drifiting off

	if move_dir.length() > 1:
		move_dir = move_dir.normalized()
	

	#--Rigidbody is disabled and uses linear_velocity instead--
	player.gravity_scale = 0

	if move_dir.length() > 0:
		var target_vel = move_dir * FishClipboard.swim_speed
		player.linear_velocity = player.linear_velocity.lerp(target_vel,FishClipboard.acceleration * delta)
	else:
		player.linear_velocity = player.linear_velocity.lerp(Vector3.ZERO , FishClipboard.water_drag * delta)


	var vel = player.linear_velocity
	vel.x = 0
	player.linear_velocity = vel

	var pos = player.global_position
	pos.x = 0
	player.global_position = pos
