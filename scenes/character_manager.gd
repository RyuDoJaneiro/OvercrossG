extends Node

@export var char_can_jump: bool = true

@export var char_body: CharacterBody3D
@export var char_data: CharacterData

@export var movement_manager: MovementManager
@export var skill_manager: SkillManager

@export var debug_container: Control

func _ready() -> void:
	char_body.name = char_data.name
	
	movement_manager.setup(char_body, char_data)
	skill_manager.setup(char_body)

func _physics_process(delta: float) -> void:
	movement_manager.physics_update(delta)
	skill_manager.physics_update(delta)
	
	movement_manager.can_jump = skill_manager.blocks_movement()
