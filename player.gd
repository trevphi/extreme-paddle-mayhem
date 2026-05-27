extends CharacterBody2D

@onready var main_node = get_parent()

const SPEED = 150.0
const MIN_Y_POS = 131
const MAX_Y_POS = 325

func _physics_process(delta: float) -> void:
	if not main_node.game_running:
		return
		
	var direction := Input.get_axis("move_up", "move_down")
	
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = 0

	move_and_slide()
	
	position.y = clampf(position.y, MIN_Y_POS, MAX_Y_POS)
