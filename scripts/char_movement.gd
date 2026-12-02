extends CharacterBody3D
@export var speed: float = 5.0
@export var gravity: float = 9.8
@export var jump_force: float = 5
@export var jump_limit: int = 1
var jump_count: int = 0

func _physics_process(delta: float) -> void:
	var direction: Vector3
	direction.x = Input.get_axis("move_left","move_right") 
	velocity.x = direction.x * speed * delta
	
	if Input.is_action_just_pressed("jump") and jump_count < jump_limit:
			velocity.y += jump_force
			jump_count += +1
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		jump_count = 0
	
	move_and_slide() 
