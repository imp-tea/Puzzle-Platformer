extends Node

@onready var viewport = $"../ViewportB"
@onready var display = %MiniMap
var last_frame
var first_frame = true
# Called when the node enters the scene tree for the first time.
func _ready():
	viewport.set_world_2d(get_viewport().get_world_2d())
	display.material.set_shader_parameter("scale", Vector2(1.0/display.scale.x, 1.0/display.scale.y))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await RenderingServer.frame_post_draw
	if not first_frame:
		display.material.set_shader_parameter("last_frame", ImageTexture.create_from_image(last_frame))
		#display.material.set_shader_parameter("top_left_uv", Vector2(display.position.x/1200.0, display.position.y/600.0))
	last_frame = viewport.get_texture().get_image().get_region(Rect2i(display.position.x, display.position.y, 64*display.scale.x , 64*display.scale.y))
	first_frame = false
	display.material.set_shader_parameter("first_frame", false)
