extends CharacterBody3D
class_name CharacterManager

@export var can_move: bool = true
@export var can_use_skill: bool = true

@export var char_data: CharacterData
var combat_data: CombatStats

@export var movement_manager: MovementManager
@export var skill_manager: SkillManager

@export var debug_container: Control

func _ready() -> void:
	name = char_data.name # Set the node's name to the OC's name
	
	combat_data = CombatStats.new(char_data.base_stats)
	movement_manager.setup(self, combat_data)
	skill_manager.setup(self)

func _physics_process(delta: float) -> void:
	movement_manager.physics_update(delta)
	
	if can_use_skill == true:
		skill_manager.physics_update(delta)
		can_move = skill_manager.char_can_move()
	
	movement_manager.can_move = can_move

func take_damage(damage: float) -> void:
	combat_data.percentage += damage
	print(combat_data.percentage)
