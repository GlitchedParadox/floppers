extends RigidBody3D

#DefineStatements
@onready var is_in_water:bool = false # Depricated replace with FishClipboard


##MovementSettings(inair)
@onready var is_charging = false
@onready var chargedone = false
@onready var targetPosZ: float = 0
@onready var maxcharge = 20

##Preloaded Scripts
const ragdollscript = preload("res://controlsfolder/playcontrols/Ragdoll.gd")
var fih_ragdoll = ragdollscript.new() #-- use this pls

##Bones
var spinebones = [
	#NormalBones--
	"Bone.001",
	"Bone.002",
	"Bone.003",
	"Bone.004"
]
var finbones = [	#NormalBones
	"Bone.005",
	"Bone.006"
]

##Tweakables
var twirl = 10


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fih_ragdoll.init(self)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	fih_ragdoll.ragdollupdate(self , delta)
	pass
