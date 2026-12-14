extends CharacterSkill
@export var hitbox: CollisionShape3D
@export var control: Label
@export var area: Area3D

func _ready() -> void:
	area.body_entered.connect(_on_area_entered)

func execute() -> void:
	if skill_timer > 0.0:
		return
	
	skill_timer = skill_time
	hitbox.disabled = false
	print("Ataque aparecido")

func physics_update(delta: float) -> void:
	if skill_timer > 0.0:
		skill_timer -= delta
	
	if is_equal_approx(skill_timer, 0.3):
		hitbox.disabled = true
		print("Ataque realizado con exito")

func blocks_movement() -> bool:
	return skill_timer > 0.0

func _on_area_entered(body: Node3D) -> void:
	print(body.name)
	if body is CharacterManager:
		body.take_damage(40.0)
