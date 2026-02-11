extends CharacterBody2D

var speed: float = 60.0
var dash_speed: float = 120.0
var dash_duration: float = 0.2
var dash_cooldown: float = 0.8

var is_dashing: bool = false
var dash_timer: float = 0.0
var dash_cooldown_timer: float = 0.0
var is_invincible: bool = false

var hp: int = 5

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var input_vector = get_input()

	update_dash(delta, input_vector)

	if not is_dashing:
		velocity = input_vector * speed
		move_and_slide()

	if Input.is_action_just_pressed("ataque"):
		attack(input_vector)

func get_input() -> Vector2:
	var dir = Vector2.ZERO
	dir.x = Input.get_action_strength("direita") - Input.get_action_strength("esquerda")
	dir.y = Input.get_action_strength("baixo") - Input.get_action_strength("cima")
	return dir.normalized()

func start_dash(input_vector: Vector2) -> void:
	if dash_cooldown_timer <= 0.0 and not is_dashing and input_vector != Vector2.ZERO:
		is_dashing = true
		is_invincible = true
		dash_timer = dash_duration
		dash_cooldown_timer = dash_cooldown
		velocity = input_vector * dash_speed

func update_dash(delta: float, input_vector: Vector2) -> void:
	if Input.is_action_just_pressed("dash"):
		start_dash(input_vector)

	if is_dashing:
		dash_timer -= delta
		move_and_slide()
		if dash_timer <= 0.0:
			is_dashing = false
			is_invincible = false

	if dash_cooldown_timer > 0.0:
		dash_cooldown_timer -= delta

func attack(input_vector: Vector2) -> void:
	if input_vector == Vector2.ZERO:
		input_vector = Vector2.DOWN
	var attack_instance = preload("res://cenas/attack.tscn").instantiate()
	attack_instance.global_position = global_position
	attack_instance.direction = input_vector
	get_parent().add_child(attack_instance)



func take_damage(amount: int) -> void:
	if not is_invincible:
		hp -= amount
		print("HP Player: ", hp)
		if hp <= 0:
			die()

func die() -> void:
	queue_free()
	print("Player morreu")
