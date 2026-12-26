extends RigidBody3D

var chargeamount = 0
var chargedone = false
var targetposZ: float
var maxcharge = 20
var moving = false
var mincharge = -20

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print("charge amount is", chargeamount)
	print("target position =", targetposZ)
	if Input.is_action_pressed("forward"):
		moving = false
		chargeamount += 8 * delta
		targetposZ = position.z + chargeamount
		if chargeamount > maxcharge:
			chargeamount = 20
	if Input.is_action_just_released("forward"):
		moving = true
		chargeamount = 0
	if moving:
		position.z = move_toward(position.z, targetposZ, 30 * delta)
	if Input.is_action_pressed("backward"):
		moving = false
		chargeamount += -8 * delta
		targetposZ = position.z + chargeamount
		if chargeamount < mincharge:
			chargeamount = -20
	if Input.is_action_just_released("backward"):
		moving = true
		chargeamount = 0
