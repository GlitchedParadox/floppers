extends Node

@onready var body: CharacterBody3D = get_parent().get_parent()

const SPEED = 1.0

var directions = [
	Vector3.RIGHT,
	Vector3.BACK,
	Vector3.LEFT,
	Vector3.FORWARD
]

func do():
	if Engine.get_physics_frames() % 45 == 0:
		var direction = directions.pick_random()

		body.velocity.x = direction.x * SPEED
		body.velocity.z = direction.z * SPEED

	if Vector2(body.velocity.x, body.velocity.z).length() > 0.01:
		body.look_at(body.global_position + Vector3(body.velocity.x, 0, body.velocity.z))
