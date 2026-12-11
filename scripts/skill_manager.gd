# This script manages all of the character's abilities.

extends Node
class_name SkillManager

var char_body: CharacterBody3D
@export var skills: Dictionary[int, CharacterSkill]

func setup(body: CharacterBody3D) -> void:
	char_body = body

func physics_update(delta: float) -> void:
	for skill in skills.values():
		skill.physics_update(delta)
		
		if Input.is_action_just_pressed(skill.input_action):
			skill.execute()


func blocks_movement() -> bool:
	for skill in skills.values():
		if skill.blocks_movement():
			return true
	
	return false
