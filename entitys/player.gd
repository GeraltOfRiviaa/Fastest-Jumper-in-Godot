extends CharacterBody2D


const SPEED = 400.0
const JUMP_VELOCITY = -700.0
@export
var GRAVITY: float = 2
var start_velocity: Vector2 = Vector2.ZERO
var jump_count = 0
func _process(delta: float) -> void:
	$AnimatedSprite2D.play()
	print($AnimatedSprite2D.animation)
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	
	if not is_on_floor():
		velocity += get_gravity() * GRAVITY * delta
	else:
		jump_count = 0	
		
	start_velocity = velocity
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$AnimatedSprite2D.animation = "jump"
		jump_count += 1
	elif Input.is_action_just_pressed("jump") and not is_on_floor() and jump_count < 2:
		velocity.y = JUMP_VELOCITY
		jump_count += 1
		$AnimatedSprite2D.animation = "double_jump"
	elif not is_on_floor() and jump_count > 2:
		$AnimatedSprite2D.animation = "fall"

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		if direction == -1.0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
		if is_on_floor():
			$AnimatedSprite2D.animation = "run"
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor():
			$AnimatedSprite2D.animation = "idle"
		elif not is_on_floor() and start_velocity.y - velocity.y > 0:
			$AnimatedSprite2D.animation = "jump"
		elif not is_on_floor() and start_velocity.y - velocity.y < 0:
			$AnimatedSprite2D.animation = "fall"
	move_and_slide()
	
