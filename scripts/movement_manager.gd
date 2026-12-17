# This scripts controls the character's walk, run, jump, and gravity.
# TODO: Input Buffering, apply force to horizontal jumps, replace global stats.

extends Node
class_name MovementManager

var char_body: CharacterBody3D
var combat_stats: CombatStats
@export var can_move: bool = true

@export var speed: float = 200.0 # This needs to be global.
@export var gravity: float = 9.8 # This needs to be global.
var jumps_left: int = 0
var jump_cut_multiplier: float = 0.5
var coyote_time: float = 0.2
var coyote_timer: float = 0.0
@export var jump_buffer_time: float = 0.15
var jump_buffer_timer: float = 0.0

func setup(body: CharacterBody3D, data: CombatStats) -> void:
	char_body = body
	combat_stats = data

func physics_update(delta: float) -> void:
	var direction: Vector3
	
	if can_move == true:
		direction.x = Input.get_axis("move_left","move_right")
		rotate_char()
	
	# Handle run and walk input.
	if Input.is_action_pressed("run"):
		char_body.velocity.x = direction.x * (speed * combat_stats.get_stat(Type.STAT.RUN_SPEED)) * delta 
	else:
		char_body.velocity.x = direction.x * (speed * combat_stats.get_stat(Type.STAT.WALK_SPEED)) * delta
		
	# Add gravity.
	if not char_body.is_on_floor():
		coyote_timer -= delta
		if coyote_timer >= 0.0 and jumps_left >= combat_stats.get_stat(Type.STAT.MAX_JUMPS):
			jumps_left -= 1
		
		if char_body.velocity.y > 0:
			char_body.velocity.y -= 9.8 * delta
		else:
			char_body.velocity.y -= gravity * delta
	elif char_body.is_on_floor():
		coyote_timer = coyote_time
		jumps_left = combat_stats.get_stat(Type.STAT.MAX_JUMPS)
	
	if jump_buffer_timer > 0.0:
		jump_buffer_timer -= delta
	
	# Handle jump input
	if Input.is_action_just_pressed("jump") and can_move == true:
		jump_buffer_timer = jump_buffer_time
	
	if jump_buffer_timer > 0.0:
		if coyote_timer > 0.0:
			char_body.velocity.y = combat_stats.get_stat(Type.STAT.MAX_JUMP_FORCE)
			coyote_timer = 0.0
			jumps_left -= 1
			jump_buffer_timer = 0.0
		elif jumps_left > 0:
			char_body.velocity.y = combat_stats.get_stat(Type.STAT.MAX_JUMP_FORCE) / 2
			jumps_left -= 1
			jump_buffer_timer = 0.0
	
	if Input.is_action_just_released("jump") and char_body.velocity.y > 0.0 and jumps_left >= combat_stats.get_stat(Type.STAT.MAX_JUMPS) - 1:
		char_body.velocity.y *= jump_cut_multiplier
	
	char_body.move_and_slide()

func rotate_char() -> void:
	if Input.is_action_pressed("move_right"):
		char_body.rotation.y = 0.0
	elif Input.is_action_pressed("move_left"):
		char_body.rotation.y = PI
