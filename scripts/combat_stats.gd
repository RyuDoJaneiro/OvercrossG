extends RefCounted
class_name CombatStats

var base_stats: BaseStats
var percentage: float = 0.0
var modifiers: Array[StatModifier] = []

func _init(stats: BaseStats) -> void:
	base_stats = stats
	
func get_stat(stat: Type.STAT) -> float:
	var value := base_stats.get_stat(stat)
	var flat_bonus := 0.0
	var percent_bonus := 0.0
	
	for modifier in modifiers:
		if modifier.stat != stat:
			continue
	
		flat_bonus += modifier.flat_value
		percent_bonus += modifier.percent_value
	
	value += flat_bonus
	value *= 1.0 + percent_bonus
	
	return value

func add_modifier(modifier: StatModifier) -> void: 
	modifiers.append(modifier)

func remove_modifier(modifier: StatModifier) -> void:
	modifiers.erase(modifier)
