extends Node3D

#Refrences
@onready var physicsrig = $PhysicRig
@onready var skeleton = $Armature/Skeleton3D
@onready var waterhb = $StateDetection

#Settings use FishClipbaord for most of settings

##Ragdolls settings
var bodies:Array[RigidBody3D] = []
var starting_transforms: Array[Transform3D] = []

var ragdoll_active = true
var has_reset = false

#joints -start (pls dont touch this)
var body_names = [
	"HeadRigid",
	"HeadToTrunkRigid",
	"TrunkRigid",
	"TrunkToTailRigid",
	"TailConnectorRigid",
	"TailFinRigid",
]

var body_masses = [
	1.2,
	1,
	1,
	0.8,
	0.6,
	0.4,
]


var jointconnections = [ ##1st is Head/name ,2nd SecondBody # 3rd is Anchore
	["HeadRigid","HeadToTrunkRigid","Head"],
	["HeadToTrunkRigid","TrunkRigid","HeadToTrunk"],
	["TrunkRigid","TrunkToTailRigid","Trunk"],
	["TrunkToTailRigid","TailConnectorRigid","TrunkToTail"],
	["TailConnectorRigid","TailFinRigid","TailConnector"],
]
#joints -end

#BoneLinks

var spinebones = [
	#NormalBones-- #1st bone is bonename , second is their respective Rigidbody
	["Bone","HeadRigid"],
	["Bone.007","HeadToTrunkRigid"],
	["Bone.001","TrunkRigid"],
	["Bone.002","TrunkToTailRigid"],
	["Bone.003","TailConnectorRigid"],
	["Bone.004","TailFinRigid"],
]
var finbones = [    #fin bones dont touchy touchy yet
	"Bone.005",
    "Bone.006"
]

var bone_offsets = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("imready")
	
	initalise_bodies()
	
	create_offsets()
	
	create_joints()
	
	for body in bodies:
		body.linear_velocity = Vector3(0, -5, 0)
	#initialise_water_detection()
	
	#StateMachine - pls dont touch also STATEMACHINE is Global
	StateMachine.DefineStates([
		InAirState.new(),
		InWaterState.new(),
		OnLandState.new(),
		CutsceneState.new(),
	])
	StateMachine.Goto("OnLand")

func create_joints() -> void: #Neccesary
	
	for connections in jointconnections:
		
		#Anchors
		var body_a = physicsrig.get_node_or_null(connections[0]) as RigidBody3D
		var body_b = physicsrig.get_node_or_null(connections[1]) as RigidBody3D
		var anchor = skeleton.get_node_or_null(connections[2]) as BoneAttachment3D
		
		if body_a == null or body_b == null or anchor == null: #Sanity Check
			push_error("Missing Body or anchor" + str(connections))
			push_warning("MissingBodyOrAnchor {Error 1}")
			continue
		
				# DEBUG: Identify exactly what is missing
		if body_a == null:
			push_error("BODY A MISSING: " + connections[0])
			
		if body_b == null:
			push_error("BODY B MISSING: " + connections[1])
			
		if anchor == null:
			push_error("ANCHOR MISSING: " + connections[2])
		
		if body_a == null or body_b == null or anchor == null:
			continue
		
		
		var joints = ConeTwistJoint3D.new()
		
		joints.name = connections[0] + "_To_" + connections[1]
		
		physicsrig.add_child(joints)
		
		joints.global_transform = anchor.global_transform
		
		joints.node_a = joints.get_path_to(body_a)
		joints.node_b = joints.get_path_to(body_b)
		
		joints.swing_span = deg_to_rad(45.0)
		joints.twist_span = deg_to_rad(25.0)
		
		joints.exclude_nodes_from_collision = true



#Settings Related
func initalise_bodies() -> void: #This script isnt neccessary but is useful for quick tweaking

	
	for i in range(body_names.size()):
		var body_name : String = body_names[i]
		 
		var body = physicsrig.get_node_or_null(body_name) as RigidBody3D
		
		if body == null:
			push_error("Missing RigidBody3D" + body_name)
			return
		
		bodies.append(body)
		
		starting_transforms.append(body.global_transform)
		
		body.mass = body_masses[i]
		
		body.freeze = false
		body.gravity_scale = 1
		body.can_sleep = false
		body.sleeping = false
		
		print("Debug Statement")
		print("BODY: ", body.name)
		print("FROZEN: ", body.freeze)
		print("GRAVITY: ", body.gravity_scale)
		print("MASS: ", body.mass)

#Detectors

func initialise_water_detection() -> void:
	waterhb.body_entered.connect(on_water_entered)
	waterhb.area_entered.connect(on_water_entered)

func reset_ragdoll() -> void:
	
	ragdoll_active = false
	
	for i in range(bodies.size()):
		var body = bodies[i]
		
		body.freeze = true
		
		body.linear_velocity = Vector3.ZERO
		body.angular_velocity = Vector3.ZERO
		
		body.global_transform = starting_transforms[i]
		
		body.sleeping = true
	
	print("reseted ragdolled")

func on_water_entered(OtherArea:Node3D) -> void:
	if not OtherArea.is_in_group("water"):
		return
	
	if has_reset:
		return
	
	has_reset = true
	
	call_deferred("reset_ragdoll")

func create_offsets() -> void:
	bone_offsets.clear()
	for connection in spinebones:
		
		var bone_index:int = skeleton.find_bone(connection[0])
		var body = physicsrig.get_node_or_null(connection[1]) as RigidBody3D
		
		if bone_index == -1 or body == null:
			print("missing ", connection)
			continue
		
		var bone_world: Transform3D = skeleton.global_transform * skeleton.get_bone_global_pose(bone_index)
		bone_offsets[bone_index] = body.global_transform.affine_inverse() * bone_world
		



func updatevisualsync() -> void:
	for connection in spinebones:
		
		var bone_index = skeleton.find_bone(connection[0])
		var body = physicsrig.get_node_or_null(connection[1]) as RigidBody3D
		
		if body == null or not bone_offsets.has(bone_index):
			print("missing", body + "//" + bone_index)
			continue
		
		var target: Transform3D = body.global_transform * bone_offsets[bone_index]
		skeleton.set_bone_global_pose(bone_index, skeleton.global_transform.affine_inverse() * target)
		
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ragdoll_active:
		updatevisualsync()



func _physics_process(_delta: float) -> void:
	pass


#$tateMachine
class InAirState:
	var name: String = "InAir"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass

class OnLandState:
	var name: String = "OnLand"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass

class InWaterState:
	var name: String = "InWater"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass

class CutsceneState:
	var name: String = "Cutscene"
	func enter(_old_state: String) -> bool: return true
	func completed() -> void: pass
