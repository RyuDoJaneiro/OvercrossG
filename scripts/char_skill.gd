# This scripts acts as base for the characters' abilities.
@abstract
extends Node3D
class_name CharacterSkill

var char_body: CharacterBody3D

@export var input_action: StringName

@export var skill_time: float = 0.0
var skill_timer: float = 0.0

func setup(body: CharacterBody3D) -> void:
	char_body = body
	
	self.collision_layer = owner.collision_layer
	self.collision_mask = owner.collision_mask

func execute() -> void:
	pass

func physics_update(_delta: float) -> void:
	pass

func char_can_move() -> bool:
	return true
