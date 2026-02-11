extends Camera2D

@onready var player = $"../player"

func _ready():
	# Centraliza a câmera no início (Sala 0,0)
	anchor_mode = Camera2D.ANCHOR_MODE_FIXED_TOP_LEFT
	position = Vector2(0, 0)

func _process(_delta):
	if player:
		# Calcula em qual coluna e linha de sala o player está
		var col = floor(player.global_position.x / 200.0)
		var row = floor(player.global_position.y / 128.0)
		
		# Define a nova posição da câmera (Canto superior esquerdo da sala)
		var target_pos = Vector2(col * 200, row * 128)
		
		# Move a câmera. Use 'position = target_pos' para pulo seco se o lerp bugar.
		position = position.lerp(target_pos, 0.2)
