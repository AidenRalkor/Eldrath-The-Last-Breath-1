extends Area2D

var damage: int = 1
var lifetime: float = 0.15
var direction: Vector2 = Vector2.ZERO
var speed: float = 100.0

func _ready() -> void:
	# Conectar sinal body_entered
	connect("body_entered", Callable(self, "_on_body_entered"))
	# Timer para destruir o ataque
	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	# Move o hitbox na direção do ataque
	position += direction * speed * delta

func _on_body_entered(body: Node) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
		queue_free() # ataque desaparece ao acertar
