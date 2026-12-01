extends CharacterBody3D
@export var speed: float = 5.0


func _physics_process(_delta: float) -> void:
	var direction: Vector3
	direction.x = Input.get_axis("move_left","move_right") 
	velocity.x = direction.x * speed
	
	move_and_slide() 
