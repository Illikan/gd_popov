extends CharacterBody2D

@export var speed := 250.0
@export var jump_force := 400.0
@export var gravity := 980.0
@export var bounce_speed := 180.0

var jump_buffer := 0.0


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer = 0.1
	else:
		jump_buffer = maxf(0.0, jump_buffer - delta)

	velocity.x = speed * Input.get_axis("left", "right")
	if not is_on_floor():
		velocity.y += gravity * delta
	elif jump_buffer > 0.0 and velocity.y >= 0.0:
		velocity.y = -jump_force
		jump_buffer = 0.0

	var falling := velocity.y > 0.0
	move_and_slide()
	if falling:
		check_landing()


func check_landing() -> void:
	for i in get_slide_collision_count():
		var hit := get_slide_collision(i)
		if hit.get_normal().y >= -0.7:
			continue
		var body := hit.get_collider()
		if body.has_method("squash"):
			body.call("squash")
			velocity.y = -bounce_speed
			jump_buffer = 0.0
			break
