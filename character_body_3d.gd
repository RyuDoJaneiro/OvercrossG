extends CharacterBody3D
@export var speed: float = 5.0


func _physics_process(_delta: float) -> void:
	var direcciones: Vector3
	direcciones.x = Input.get_axis("move_left","move_right") 
	velocity.x = direcciones.x * speed
	
	move_and_slide() 
