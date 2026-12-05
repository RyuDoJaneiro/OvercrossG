extends Resource
class_name BaseStats

@export var max_jump_force: float = 10
@export var max_jumps: int = 2
@export var weight: float = 1.0
@export var walk_speed: float = 1.0
@export var run_speed: float = 2

func get_stat(stat: Type.STAT) -> float:
	match stat:
		Type.STAT.WEIGHT:
			return weight
		Type.STAT.MAX_JUMP_FORCE:
			return max_jump_force
		Type.STAT.MAX_JUMPS:
			return max_jumps
		Type.STAT.WALK_SPEED:
			return walk_speed
		Type.STAT.RUN_SPEED:
			return run_speed
	
	return 0.0
