extends CharacterBody3D

@export var character_data: CharacterData
var combat_stats: CombatStats

@export var speed: float = 200.0 # This needs to be global.
@export var gravity: float = 9.8 # This needs to be global.
var jumps_left: int = 0
var jump_cut_multiplier: float = 0.5
var coyote_time: float = 0.2
var coyote_timer: float = 0.0

@export var debug_text0: Label
@export var debug_text1: Label

func _ready() -> void:
	combat_stats = CombatStats.new(character_data.base_stats)

func _physics_process(delta: float) -> void:
	debug()
	
	var direction: Vector3
	direction.x = Input.get_axis("move_left","move_right") 
	
	# Handle run and walk input.
	if Input.is_action_pressed("run"):
		velocity.x = direction.x * (speed * combat_stats.get_stat(Type.STAT.RUN_SPEED)) * delta 
	else:
		velocity.x = direction.x * (speed * combat_stats.get_stat(Type.STAT.WALK_SPEED)) * delta
		
	# Add gravity.
	if not is_on_floor():
		coyote_timer -= delta
		if coyote_timer >= 0.0 and jumps_left >= combat_stats.get_stat(Type.STAT.MAX_JUMPS):
			jumps_left -= 1
		
		if velocity.y > 0:
			velocity.y -= 9.8 * delta
		else:
			velocity.y -= gravity * delta
	elif is_on_floor():
		coyote_timer = coyote_time
		jumps_left = combat_stats.get_stat(Type.STAT.MAX_JUMPS)
	
	# Handle jump input
	if Input.is_action_just_pressed("jump"):
		if coyote_timer > 0.0:
			velocity.y = combat_stats.get_stat(Type.STAT.MAX_JUMP_FORCE)
			coyote_timer = 0.0
			jumps_left -= 1
		elif jumps_left > 0:
			velocity.y = combat_stats.get_stat(Type.STAT.MAX_JUMP_FORCE) / 2
			jumps_left -= 1
	
	if Input.is_action_just_released("jump") and velocity.y > 0.0 and jumps_left >= combat_stats.get_stat(Type.STAT.MAX_JUMPS) - 1:
		velocity.y *= jump_cut_multiplier
	
	rotate_char()
	move_and_slide()

func rotate_char() -> void:
	if Input.is_action_pressed("move_right"):
		rotation.y = 0.0
	elif Input.is_action_pressed("move_left"):
		rotation.y = PI

func debug() -> void:
	debug_text0.text = "Jumps Left: %d" % jumps_left
