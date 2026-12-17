# This script manages all of the character's abilities.

extends Node
class_name SkillManager

var char_body: CharacterBody3D
@export var skills: Dictionary[int, CharacterSkill]

func setup(body: CharacterBody3D) -> void:
	char_body = body
	
	for skill in skills.values():
		skill.setup(body)

func physics_update(delta: float) -> void:
	for skill in skills.values():
		skill.physics_update(delta)
		
		if Input.is_action_just_pressed(skill.input_action):
			skill.execute()


func char_can_move() -> bool:
	for skill in skills.values():
		if skill.char_can_move():
			return false
	
	return true
