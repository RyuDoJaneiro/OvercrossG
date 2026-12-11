# This scripts acts as base for the characters' abilities.

extends Node
class_name CharacterSkill

@export var input_action: StringName
@export var skill_time: float = 0.0
var skill_timer: float = 0.0
var char_body: CharacterBody3D

func setup(body: CharacterBody3D) -> void:
	char_body = body

func execute() -> void:
	pass

func physics_update(_delta: float) -> void:
	pass

func blocks_movement() -> bool:
	return false
