extends CharacterBody2D

@onready var main_node = get_parent()

const SPEED = 150.0
const MIN_Y_POS = 131
const MAX_Y_POS = 325
const BUFFER_ZONE = 10.0
const VISION = 150.0

func _physics_process(delta: float) -> void:
	if not main_node.game_running:
		return
	
	var ball_y = main_node.get_node("Ball").position.y
	var ball_x = main_node.get_node("Ball").position.x
	
	if ball_x > position.x - VISION:
		if abs(ball_y - position.y) < BUFFER_ZONE:
			velocity.y = 0
		elif ball_y < position.y:
			velocity.y = -SPEED
		else:
			velocity.y = SPEED
	else:
		velocity.y = 0
	
	move_and_slide()
	
	position.y = clampf(position.y, MIN_Y_POS, MAX_Y_POS)
