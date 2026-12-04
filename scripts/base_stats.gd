extends Resource
class_name BaseStats

@export var jump_force: float = 5.5
@export var jump_limit: int = 1 # Number of jumps while on air, grounded jump doesn't count.
@export var weight: float = 1.0

func get_stat(stat: Type.STAT) -> float:
	match stat:
		Type.STAT.WEIGHT:
			return weight
		Type.STAT.JUMP_FORCE:
			return jump_force
		Type.STAT.JUMP_LIMIT:
			return jump_limit
	
	return 0.0
