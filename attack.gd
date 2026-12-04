extends Node

@onready var body: CharacterBody3D = get_parent().get_parent()

@export var attack_speed := 2.0

func do():
	var direction = body.global_position.direction_to(body.target.global_position)
	direction.y = 0

	body.velocity.x = direction.x * attack_speed
	body.velocity.z = direction.z * attack_speed

	body.look_at(body.global_position + direction)
