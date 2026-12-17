extends CharacterBody2D
class_name Playuh

const JUMP_VELOCITY = -400.0
const SPEED = 250.0

func _physics_process(delta: float) -> void:
	velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	velocity.x = SPEED

	move_and_slide()
