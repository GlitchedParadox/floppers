extends Node

@export var speed := 0.4

@onready var body: CharacterBody3D = get_parent().get_parent()

func do():
	body.navigation_agent_3d.set_target_position(body.target.global_position)

	var nextPathPosition = body.navigation_agent_3d.get_next_path_position()

	var direction = body.global_position.direction_to(nextPathPosition)
	direction.y = 0

	var calculateVelocity = direction.normalized() * speed

	body.velocity.x = calculateVelocity.x
	body.velocity.z = calculateVelocity.z

	if calculateVelocity.length() > 0.01:
		body.look_at(body.global_position + calculateVelocity)
