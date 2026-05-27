extends CharacterBody2D

@onready var main_node = get_parent()

const PADDLE_HEIGHT = 64
const BALL_START_X_POS = 320
const BALL_START_Y_POS = 229
const SPEED = 250.0
const X_DIRECTION_CHOICES = [-1, 1]
const MIN_LAUNCH_ANGLE = -0.8
const MAX_LAUNCH_ANGLE = 0.8
const MIN_Y_POS = 103
const MAX_Y_POS = 352
var direction = Vector2()


func _physics_process(delta: float) -> void:
	if not main_node.game_running:
		return
	
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		# this gets the paddle info at point of impact
		var collider = collision.get_collider()
		var hit_paddle_spot_y = position.y - collider.position.y
		var new_angle_multiplier = hit_paddle_spot_y / (PADDLE_HEIGHT / 2)
		velocity.x *= -1
		# if ball hits lower part of paddle, go down and vice versa
		velocity.y = new_angle_multiplier * SPEED
	
	# wall collision
	if position.y <= MIN_Y_POS:
		position.y = MIN_Y_POS
		velocity.y *= -1
	
	if position.y >= MAX_Y_POS:
		position.y = MAX_Y_POS
		velocity.y *= -1
	
func start_ball_movement():
	# set start position and make sure velocity is 0
	position = Vector2(BALL_START_X_POS, BALL_START_Y_POS)
	velocity = Vector2.ZERO
	# select random angle and direction for ball start
	direction = Vector2(X_DIRECTION_CHOICES.pick_random(), randf_range(MIN_LAUNCH_ANGLE, MAX_LAUNCH_ANGLE)).normalized()
	# wait 1 sec before ball begins to move
	await get_tree().create_timer(1.0).timeout
	# make ball go
	velocity = SPEED * direction
