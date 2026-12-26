local fishbones = {}

local is_ragdoll_enabled = false
local time_passed = 0.0
local current_bend = 0.0
local skeleton = nil
local is_enabled = true

-- tweakable spring/flop feel
local wiggle_speed = 10
local wiggle_strenght = 0.14
local turn_lag_strength = 0.04
local spring_stiffness = 8

local spinebones = {
--NormalBones--
	"Bone.001",
	"Bone.002",
	"Bone.003",
	"Bone.004",
}

local finbones = {
--NormalBones--
	"Bone.005",
	"Bone.006",
}

local spine_indices = {}
local fin_indices = {}

function fishbones.init(player)
	skeleton = player:find_child("Skeleton3D",true,false)
	if not skeleton then return end

	spine_indices = {}
	for _, name in ipairs(spinebones) do
		local idx= skeleton:find_bone(name)
		if idx ~= -1 then
			table.insert(spine_indices, idx)
		end
	end

	fin_indices = {}
	for _, name in ipairs(finbones) do
		local idx= skeleton:find_bone(name)
		if idx ~= -1 then
			table.insert(fin_indices, idx)
		end
	end
end

function fishbones.set_enabled(enabled)
	is_enabled = enabled
	if not is_enabled and skeleton then
		for _, idx in ipairs(spine_indices) do
			skeleton:reset_bone_pose(idx)
		end
		for _, idx in ipairs(fin_indices) do
			skeleton:reset_bone_pose(idx)
		end
	end

end

function fishbones.update(player, delta)
	if not is_enabled or not skeleton then return end

	local speed = player.linear_velocity:length()
	time_passed = time_passed + delta * (3.0 + speed * 0.4)

	local target_bend = -player.linear_velocity.y * turn_lag_strength
	target_bend = math.max(-0.35,math.min(0.35,target_bend))
	current_bend = current_bend + (target_bend - current_bend) * math.min(spring_stiffness * delta,1.0)

	for i, idx in ipairs(spine_indices) do
		local wave = math.sin(time_passed - (i * 0.6)) * wiggle_strenght * math.min(speed / 10.0, 1.5)
		local rot_x = Quaternion(Vector3.RIGHT, current_bend)
		local rot_y = Quaternion(Vector3.UP, wave) 
		skeleton:set_bone_pose_rotation(idx, rot_x * rot_y)
	end
	
	for i, idx in ipairs(fin_indices) do
		local flap = math.sin(time_passed * 1.2 + i) * 0.2
		skeleton:set_bone_pose_rotation(idx, Quaternion(Vector3.FORWARD, flap))
	end

end



return fishbones
