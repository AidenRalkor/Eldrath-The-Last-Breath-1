extends Node2D

@onready var tile_map = $TileMapLayer

const ATLAS_ID = 1 

const TILE_CHAO = Vector2i(3, 14)   
const TILE_PAREDE = Vector2i(0, 13) 

@export var largura = 30
@export var altura = 30

func _ready():
	await get_tree().process_frame
	if tile_map:
		gerar_mapa()
	else:
		print("ERRO: O nó TileMapLayer não foi encontrado!")

func gerar_mapa():
	tile_map.clear()
	randomize()
	
	var source = tile_map.tile_set.get_source(ATLAS_ID)
	if not source:
		print("ERRO CRÍTICO: Não existe Atlas com ID ", ATLAS_ID, ". Verifique no TileSet!")
		return

	for x in range(largura):
		for y in range(altura):
			tile_map.set_cell(Vector2i(x, y), ATLAS_ID, TILE_PAREDE)
	
	var passos = 350
	var pos_atual = Vector2i(largura/2, altura/2)

	for i in range(passos):
		tile_map.set_cell(pos_atual, ATLAS_ID, TILE_CHAO)
		var direcoes = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]
		pos_atual += direcoes[randi() % 4]
		
		pos_atual.x = clamp(pos_atual.x, 1, largura - 2)
		pos_atual.y = clamp(pos_atual.y, 1, altura - 2)
	
	var player = get_tree().root.find_child("player", true, false)
	if player:
		var pos_pixels = tile_map.map_to_local(Vector2i(largura/2, altura/2))
		player.global_position = pos_pixels
		print("Mapa gerado e Player posicionado em: ", pos_pixels)
