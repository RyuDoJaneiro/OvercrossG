extends CharacterSkill
@onready var hitbox: CollisionShape3D = self.get_child(0)

func _ready() -> void:
	self.body_entered.connect(_on_area_entered)

func execute() -> void:
	if skill_timer > 0.0:
		return
	
	skill_timer = skill_time
	hitbox.disabled = false
	print("Ataque aparecido")

func physics_update(delta: float) -> void:
	if skill_timer > 0.0:
		skill_timer -= delta
	
	if is_equal_approx(skill_timer, 0.2):
		hitbox.disabled = true
		print("Ataque realizado con exito")

func char_can_move() -> bool:
	return skill_timer > 0.0

func _on_area_entered(body: Node3D) -> void:
	print(body.name)
	if body is CharacterManager:
		body.take_damage(1.0)
	print("daño realizado %s" % body.combat_data.percentage)
