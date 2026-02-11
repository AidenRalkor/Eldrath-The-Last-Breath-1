extends CharacterBody2D

var hp: int = 3
var speed: float = 30.0
var damage: int = 1

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var dir = (player.global_position - global_position).normalized()
		velocity = dir * speed
		move_and_slide()

func take_damage(amount: int) -> void:
	hp -= amount
	sprite.modulate = Color(1, 0.5, 0.5) # pisca vermelho
	await get_tree().create_timer(0.1).timeout
	sprite.modulate = Color(1,1,1)
	if hp <= 0:
		die()

func die() -> void:
	queue_free()
	print("Inimigo derrotado")

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.take_damage(damage)
