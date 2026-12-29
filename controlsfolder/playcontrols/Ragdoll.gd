var was_in_air = false 
var time_passed = 0.0
var current_bend = 0.0
var skeleton = null
var is_enabled = true

#tweakable spring/flop feel
var wiggle_speed = 10
var wiggle_strenght = 0.45
var turn_lag_strength = 0.04
var spring_stiffness = 8

var spinebones = [
	#NormalBones--
	"Bone",
	"Bone.001",
	"Bone.002",
	"Bone.003",
	"Bone.004"
]
var finbones = [	#NormalBones
	"Bone.005",
	"Bone.006"
]


var spine_indices = []
var fin_indices = []

func init(player:Node) -> void:
	skeleton = player.find_child("Skeleton3D",true,false) as Skeleton3D
	if skeleton == null:
		return

	spine_indices.clear()
	for bone_name in spinebones:
		var idx= skeleton.find_bone(bone_name)
		if idx != -1:
			spine_indices.append(idx)


	fin_indices.clear()
	for bone_name in finbones:
		var idx= skeleton.find_bone(bone_name)
		if idx != -1:
			fin_indices.append(idx)



func ragdollupdate(player:RigidBody3D, delta: float) -> void:
	if not skeleton:
		return
	
	if FishClipboard.state != "inair":
		print(FishClipboard.state)
		
		if was_in_air:
			#resetbones
			for idx in spine_indices:
				skeleton.reset_bone_pose(idx)

			for idx in fin_indices:
				skeleton.reset_bone_pose(idx)
		was_in_air = false
		
		return
	
	was_in_air = true
	
	var speed = player.linear_velocity.length()
	time_passed = time_passed + delta * (3.0 + speed * 0.4)

	var target_bend = -player.linear_velocity.y* turn_lag_strength
	target_bend = max(-0.35,min(0.35,target_bend))
	current_bend += (target_bend - current_bend) * min(spring_stiffness * delta,1.0)

	for i in range(spine_indices.size()):
		var idx = spine_indices[i]
		
		var bend_multiplier = float(i+1) / spine_indices.size()
		var wave = sin(time_passed -(i*0.6))

		var bend = wave * wiggle_strenght * bend_multiplier
		bend *= min(speed/ 10, 1.5)
		
		var rot = Quaternion(Vector3.UP, bend)
		
		skeleton.set_bone_pose_rotation(idx ,rot )
		#var wave = sin(time_passed - (i * 0.6)) * wiggle_strenght * min(speed / 10.0, 1.5)
		#var turn = current_bend
		#var rot = Quaternion(Vector3.UP,wave+turn)
		
		#skeleton.set_bone_pose_rotation(idx,rot)
		
		#var rot_x = Quaternion(Vector3.RIGHT, current_bend)
		#var rot_y = Quaternion(Vector3.UP, wave) 
		#skeleton.set_bone_pose_rotation(idx, rot_x * rot_y)

	
	for i in range(fin_indices.size()):
		var idx = fin_indices[i]
		
		var flap = sin(time_passed * 1.2 + i) * 0.2
		skeleton.set_bone_pose_rotation(idx, Quaternion(Vector3.FORWARD, flap))
