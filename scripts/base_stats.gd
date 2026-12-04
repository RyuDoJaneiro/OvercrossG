extends Resource
class_name BaseStats

@export var jump_force: float = 5.5
@export var max_jumps: int = 2
@export var weight: float = 1.0

func get_stat(stat: Type.STAT) -> float:
	match stat:
		Type.STAT.WEIGHT:
			return weight
		Type.STAT.JUMP_FORCE:
			return jump_force
		Type.STAT.MAX_JUMPS:
			return max_jumps
	
	return 0.0
