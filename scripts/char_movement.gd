extends CharacterBody3D

@export var character_data: CharacterData
@export var speed: float = 300.0
@export var gravity: float = 9.8
var combat_stats: CombatStats
var jump_count: int = 0
var coyote_time: float = 0.5
var can_jump: bool = true

func _ready() -> void:
	combat_stats = CombatStats.new(character_data.base_stats)

func _physics_process(delta: float) -> void:
	var direction: Vector3
	direction.x = Input.get_axis("move_left","move_right") 
	velocity.x = direction.x * speed * delta
	
	# Handle jump input
	if Input.is_action_just_pressed("jump") and can_jump:
			velocity.y = combat_stats.get_stat(Type.STAT.JUMP_FORCE)
			jump_count += +1
			
			if jump_count < combat_stats.get_stat(Type.STAT.JUMP_LIMIT):
				can_jump = false
	
	# Add gravity.
	if not is_on_floor():
		if can_jump:
			get_tree().create_timer(coyote_time).timeout.connect(coyote_timeout)
		
		if velocity.y > 0:
			velocity.y -= 9.8 * delta
		else:
			velocity.y -= gravity * delta
	else:
		jump_count = 0
		can_jump = true
		
	if Input.is_action_pressed("move_right"):
		rotation.y = 0.0
	elif Input.is_action_pressed("move_left"):
		rotation.y = PI
	
	move_and_slide()

func coyote_timeout() -> void:
	can_jump = false
