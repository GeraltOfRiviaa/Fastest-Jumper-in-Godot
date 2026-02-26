extends CharacterBody2D


const SPEED: float = 300.0
const JUMP_VELOCITY: float = -400.0
var direction: int = 1
var start_position: Vector2 = Vector2.ZERO

func _ready() -> void:
	start_position = position
	$StopTimer.start()
	print(start_position.x + 50)
	print(start_position.x - 50)
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if position.x != start_position.x + 50 and direction == 1:
		velocity.x = direction * SPEED
	elif position.x != start_position.x - 50 and direction == -1:
		velocity.x = direction * SPEED
	elif position.x == start_position.x + 50 and direction == 1:
		$AnimatedSprite2D.flip_h
		direction = -1
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	elif position.x == start_position.x - 50 and direction == -1:
		$AnimatedSprite2D.flip_h
		direction = -1
		velocity.x = move_toward(velocity.x, 0, SPEED)
	

	
	
		
	move_and_slide()


func _on_stop_timer_timeout() -> bool:
	return true
