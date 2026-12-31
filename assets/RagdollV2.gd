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


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func create_joints() -> void:
	pass

func initalise_bodies() -> void:
	pass

func initialise_water_detection() -> void:
	pass

func on_water_entered(Area:Area3D) -> void:
	#Write %area3d logic here
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
