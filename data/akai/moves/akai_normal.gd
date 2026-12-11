extends CharacterSkill
@export var hitbox: CollisionShape3D
@export var control: Label

func execute() -> void:
	if skill_timer > 0.0:
		return
	
	skill_timer = skill_time
	hitbox.disabled = false
	print("Ataque aparecido")

func physics_update(_delta: float) -> void:
	control.text = "%.2f" % skill_timer
	if skill_timer > 0.0:
		skill_timer -= _delta
	
	if is_equal_approx(skill_timer, 0.3):
		hitbox.disabled = true
		print("Ataque realizado con exito")

func blocks_movement() -> bool:
	return skill_timer > 0.0
