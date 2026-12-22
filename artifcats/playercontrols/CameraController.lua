--Camera Settings
local cameraoffest = Vector3(100,0,0)
local camerarotation = Vector3(20,90,00) --xyz
local followspeed = 5.0 

local CameraController = {}

function CameraController:init(player)
	--here so can call it no error
end

function CameraController.set_view(new_offset, new_rotation)
	if new_offset then cameraoffest = new_offset end
	if new_rotation then camerarotation = new_rotation end
end

function CameraController.update(player,delta)

	local camera = player:get_viewport():get_camera_3d()
	if not camera then return end

	local player_position = player.global_position
	local target_position = player_position + cameraoffest

	camera.global_position = camera.global_position:lerp(
		target_position,
		math.min(followspeed * delta, 1.0)
	)

		camera.rotation_degrees = camera.rotation_degrees:lerp(
		camerarotation,
		math.min(followspeed * delta, 1.0)
	)
end

return CameraController
