local playerdata = require("controlsfolder/playercontrols/Playerdata")


local watermovementscript = {}

--Tweak to adjust the weight of the fish and feel
local swim_Speed = 28.0 -- max swim speed
local acceleration = 5.0 --how quickly fish reachs target speed
local water_Drag = playerdata.waterresistance -- how quickly the fish slows down
local turn_speed = 5.0 -- how quickl;y the fish turns the the mouse

function watermovementscript.init(player)
end

local function smooth_angle(current,target,weight)
	local diff = (target - current + math.pi) % (2 * math.pi) - math.pi
	return current + diff * math.min(weight, 1.0)
end

function watermovementscript.update(player,delta)

	if playerdata.current_state ~= "inwater" then return end

	local viewport = player:get_viewport()
	local camera = viewport:get_camera_3d()
	local mouse_2d = viewport:get_mouse_position()

	local ray_origin = camera:project_ray_origin(mouse_2d)
	local ray_dir = camera:project_ray_normal(mouse_2d)

	if math.abs(ray_dir.x) > 0.0001 then
		local t = -ray_origin.x / ray_dir.x
		local mouse_world_pos = ray_origin + (ray_dir * t)

		local diff = mouse_world_pos - player.global_position
		local target_angle = math.atan(-diff.y, diff.z)

		local rot = player.rotation
		rot.x = smooth_angle(rot.x, target_angle, turn_speed * delta)
		player.rotation = rot
	end

	local foward_input = 0
	local strafe_input = 0

	--MOVE LOGIC--
	if Input:is_key_pressed(KEY_W) then
		foward_input = foward_input + 1
	end

	if Input:is_key_pressed(KEY_S) then
		foward_input = foward_input - 0.5
	end

	if Input:is_key_pressed(KEY_A) then
		strafe_input = strafe_input -0.7
	end

	if Input:is_key_pressed(KEY_D) then
		strafe_input = strafe_input + 0.7
	end

	local move_dir = (player.transform.basis.z * foward_input) + (player.transform.basis.y*strafe_input)
	move_dir.x = 0 --Prevents drifiting off

	if move_dir:length() > 1 then
		move_dir = move_dir:normalized()
	end

	--Rigidbody is disabled and uses linear_velocity instead--
	player.gravity_scale = 0

	if move_dir:length() > 0 then
		local target_vel = move_dir * swim_Speed
		player.linear_velocity = player.linear_velocity:lerp(target_vel,acceleration * delta)
	else
		player.linear_velocity = player.linear_velocity:lerp(Vector3.ZERO , water_Drag * delta)
	end

	local vel = player.linear_velocity
	vel.x = 0
	player.linear_velocity = vel

	local pos = player.global_position
	pos.x = 0
	player.global_position = pos

end

return watermovementscript

 
