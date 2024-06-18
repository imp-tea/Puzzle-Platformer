extends Node2D

@onready var tiles: TileMap = $Tiles
@onready var player = %Player
@onready var area = $Area2D
var dragging = false
var hovering = false
var old_mouse_pos = Vector2(0.0, 0.0)
var player_displacement = Vector2(0.0, 0.0)
var has_player = false
var tile_dict: Dictionary = {
	"TL" : Vector2(0,0),
	"T" : Vector2(1,0),
	"TR" : Vector2(2,0),
	"MBR" : Vector2(3,0),
	"MBL" : Vector2(4,0),
	"L" : Vector2(0,1),
	"M" : Vector2(1,1),
	"R" : Vector2(2,1),
	"MTR" : Vector2(3,1),
	"MTL" : Vector2(4,1),
	"BL" : Vector2(0,2),
	"B" : Vector2(1,2),
	"BR" : Vector2(2,2)
}

@export var terrain_map:Array = [[false in range(16)] in range(16)]
@export var snap = 16
@export var locked = false

func _ready():
	if locked:
		$Lock.visible = false
	position = Vector2(round(position.x/256)*256, round(position.y/256)*256)
	#if terrain_map.size() == 0:
		#new_terrain()
	#set_terrain()

func _process(_delta):
	if not locked:
		if Input.is_action_just_pressed("drag") and hovering:
			dragging = true
			old_mouse_pos = get_global_mouse_position()
			#if contains_player():
				#has_player = true
				#player_displacement = player.position - position
		if Input.is_action_just_released("drag"):
			if dragging:
				position = Vector2(round(position.x/snap)*snap, round(position.y/snap)*snap)
				#if has_player:
					#has_player = false
					#player.position = position + player_displacement
			dragging = false
	

func _physics_process(delta):
	if contains_player():
		player.weightless = false
		locked = true
		$Lock.visible = false
	if dragging:
		#if has_player:
			#player.position = position + player_displacement
		position += get_global_mouse_position() - old_mouse_pos
		old_mouse_pos = get_global_mouse_position()

func new_terrain():
	terrain_map = []
	for y in range(16):
		terrain_map.append([])
		for x in range(16):
				terrain_map[y].append(false)
	
func set_terrain():
	var terrain_cells:Array = []
	for y in range(terrain_map.size()):
		for x in range(terrain_map[y].size()):
			if terrain_map[y][x]:
				terrain_cells.append(Vector2(x, y))
	tiles.set_cells_terrain_connect(0, terrain_cells, 0, 0);

func contains_player():
	if area.overlaps_body(player):
		return true
	return false


func _on_area_2d_body_exited(body):
	if body.is_in_group("player"):
		body.weightless = true

