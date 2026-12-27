extends Node


# --- Tunable Stats (Change here to balance everywhere!) ---
var max_health: float = 100.0
var health: float = 100.0
var max_energy: float = 100.0 #Use this for SprintSpeed
var energy: float = 100.0
var weight: float = 1 # gravity applied

#Recoverys
var energy_drain_rate: float = 23.0 # Drains while sprinting
var energy_regen_rate: float = 10.0 # Recharges when not sprinting
#Rar
var health_drain_rate: float = 23.0 # Drains while sprinting
var health_regen_rate: float = 10.0 # Recharges when not sprinting

#Postions
var PlrYvalue:float = 0
var PlrXvalue:float = 0
var PlrZvalue:float = 0

var PlrRotY:float = 0
var PlrRotX:float = 0
var PlrRotZ:float = 0

var Momentum:float = 0

#Movespeed,aceel variables
var swim_speed: float = 28
var acceleration: float = 28
var water_drag: float = 28
var turn_speed: float = 28

#States
var state = "inair" # other states are inair,inwater,frozen(use this for pre cutscene)

# --- Live Cooldowns & States  ((placeholders)---
var Ability1_Cd: float = 0
var Ability2_CD: float = 0
#Is holding..
var IsSprinting: bool = false
var HasProcUpdraft: bool = false
var IsInWater:bool = false

var gold: float = 0
var inventory: Array = []

# Automatically ticks down cooldowns & updates energy globally even when swapped!
func _process(delta: float) -> void: # just incase you want to use it
	if Ability1_Cd > 0.0:
		Ability1_Cd = max(0.0, Ability1_Cd - delta)
	if Ability2_CD > 0.0:
		Ability2_CD = max(0.0, Ability2_CD - delta)
	
	if IsSprinting:
		energy = max(0.0, energy - energy_drain_rate * delta)
	else:
		energy = min(max_energy, energy + energy_regen_rate * delta * 0.5)
		
